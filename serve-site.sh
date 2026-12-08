#!/bin/bash
set -e

container system start >/dev/null 2>&1 || true
container run --rm -it -p 4000:4000 \
  -v "$PWD":/srv/jekyll \
  -v mybbc-gems:/usr/local/bundle \
  -w /srv/jekyll ruby:3.1 \
  bash -c "bundle install && bundle exec jekyll serve --host 0.0.0.0 --force_polling"
