#!/bin/bash
set -e

# Substitute environment variables in production.yaml
# We use a pattern that matches exactly what we put in production.yaml
# Note: sed delimiter is | to avoid issues with slashes in URLs if any

echo "Injecting configuration from environment..."

sed -i "s|\${SERVERPOD_DATABASE_HOST}|$SERVERPOD_DATABASE_HOST|g" config/production.yaml
sed -i "s|\${SERVERPOD_DATABASE_PORT}|$SERVERPOD_DATABASE_PORT|g" config/production.yaml
sed -i "s|\${SERVERPOD_DATABASE_NAME}|$SERVERPOD_DATABASE_NAME|g" config/production.yaml
sed -i "s|\${SERVERPOD_DATABASE_USER}|$SERVERPOD_DATABASE_USER|g" config/production.yaml
sed -i "s|\${SERVERPOD_DATABASE_PASS}|$SERVERPOD_DATABASE_PASS|g" config/production.yaml

sed -i "s|\${SERVERPOD_REDIS_ENABLED}|$SERVERPOD_REDIS_ENABLED|g" config/production.yaml
sed -i "s|\${SERVERPOD_REDIS_HOST}|$SERVERPOD_REDIS_HOST|g" config/production.yaml
sed -i "s|\${SERVERPOD_REDIS_PASSWORD}|$SERVERPOD_REDIS_PASSWORD|g" config/production.yaml

sed -i "s|\${API_HOST}|$API_HOST|g" config/production.yaml
sed -i "s|\${INSIGHTS_HOST}|$INSIGHTS_HOST|g" config/production.yaml
sed -i "s|\${WEB_HOST}|$WEB_HOST|g" config/production.yaml

echo "Configuration injected. Starting server..."
exec ./server "$@"
