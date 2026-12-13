#!/usr/bin/env bash
# One-time setup: creates the Rails app around the files already in this
# repository, then commits the result. It removes itself when it is done.
set -euo pipefail
APP_NAME=re-former
RAILS_NEW_OPTIONS=""
COMMIT_MESSAGE="Create the re-former app with a users table"

APP_NAME="${APP_NAME:?}"
gem install rails --no-document
rails new "/tmp/gen/$APP_NAME" --skip-docker --skip-kamal --skip-thruster --skip-ci $RAILS_NEW_OPTIONS
rsync -a --ignore-existing --exclude .git "/tmp/gen/$APP_NAME/" ./
bundle install

bin/rails generate migration CreateUsers username:string email:string password:string

bin/rails db:migrate
bin/rubocop -A || true
bin/rails db:test:prepare
bin/rails test

rm -f bootstrap.sh
git config user.name "NikhilAhir03"
git config user.email "nikhilgoziya25@gmail.com"
git add -A
git commit -m "$COMMIT_MESSAGE"
git push
