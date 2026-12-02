#!/usr/bin/env bash
# Runtime command for dPanel: run migrations, then serve on the port dPanel assigned.
set -euo pipefail

cd "$(dirname "$0")/../.."

# dPanel's database helper writes DB_* variables; Laravel Rust reads DATABASE_URL.
if [ -z "${DATABASE_URL:-}" ] && [ -n "${DB_HOST:-}" ]; then
    DATABASE_URL="$(python3 -c 'import os, urllib.parse as u
q = lambda k: u.quote(os.environ.get(k, ""), safe="")
print("postgres://%s:%s@%s:%s/%s" % (q("DB_USERNAME"), q("DB_PASSWORD"), os.environ["DB_HOST"], os.environ.get("DB_PORT", "5432"), q("DB_DATABASE")))')"
    export DATABASE_URL
fi

export SERVER_HOST="${SERVER_HOST:-0.0.0.0}"
export SERVER_PORT="${PORT:-${SERVER_PORT:-8000}}"

./target/release/laravel-rust-skeleton migrate --force
exec ./target/release/laravel-rust-skeleton
