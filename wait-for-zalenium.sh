#!/bin/bash
set -e

host="zalenium"
port=4444   # Correct port for Selenium Grid

echo "Waiting for Zalenium at $host:$port..."
until nc -z $host $port; do
  sleep 2
done

echo "Zalenium is up!"
exec "$@"
