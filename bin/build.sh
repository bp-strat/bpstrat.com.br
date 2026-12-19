#!/usr/bin/env bash
set -euo pipefail

destination="${1:-_site}"
commit_sha="$(git rev-parse --short HEAD)"

export JEKYLL_ENV=production
export SASS_SILENCE_DEPRECATIONS=all

bundle exec ruby test/validate_editorial_todo.rb
build_config="$(mktemp "${TMPDIR:-/tmp}/bpstrat-build.XXXXXX.yml")"
trap 'rm -f -- "$build_config"' EXIT
printf 'commit_sha: "%s"\n' "$commit_sha" > "$build_config"
bundle exec jekyll clean \
  --config "_config.yml,$build_config" \
  --destination "$destination"
bundle exec jekyll build \
  --strict_front_matter \
  --config "_config.yml,$build_config" \
  --destination "$destination"
ruby test/validate_agent_markdown.rb "$destination"
