#!/usr/bin/env bash
# exit on error
set -o errexit

echo "==> Installing Ruby dependencies"
bundle install

echo "==> Installing Node dependencies"
npm install

echo "==> Building frontend bundle (webpack)"
NODE_OPTIONS=--openssl-legacy-provider npm run build

echo "==> Precompiling Rails assets"
bundle exec rake assets:precompile
bundle exec rake assets:clean

echo "==> Running database migrations"
bundle exec rake db:migrate

echo "==> Seeding database (best-effort)"
bundle exec rails db:seed || echo "WARNING: seed failed, continuing"
