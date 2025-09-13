#!/bin/sh
set -e

echo "Running bin/setup..."
bin/setup

echo "Running database migrations..."
bin/rails db:migrate

echo "Enabling caching in dev"
bin/rails dev:cache

echo "Starting Rails server..."
exec "$@"