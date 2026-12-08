#!/bin/bash
set -e  # stop immediately if any command fails

container system start >/dev/null 2>&1 || true
container run --rm \
  -v "$PWD":/srv/jekyll \
  -v mybbc-gems:/usr/local/bundle \
  -w /srv/jekyll ruby:3.1 \
  bash -c "bundle install && bundle exec jekyll build"
wrangler pages deploy _site --project-name=mybbc-diary --branch=main
