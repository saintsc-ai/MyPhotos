#!/usr/bin/env sh
# pip-audit over the locked dependencies, minus the findings accepted in
# .trivyignore. Needs pip-audit on PATH. Shared by predeploy-scan.sh and the
# security-scan workflow so both apply the same exceptions.
# POSIX sh: predeploy-scan.sh runs it inside a slim container.

set -eu
cd "$(dirname "$0")/.."

set --
for id in $(tr -d '\r' < .trivyignore | sed 's/#.*//'); do
  set -- "$@" --ignore-vuln "$id"
done

exec pip-audit --require-hashes --disable-pip "$@" -r requirements/docker.lock.txt
