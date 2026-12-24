#!/usr/bin/env bash
# Start ERPNext (synthetic data only) from the official frappe_docker demo compose file.
# The compose file is pinned to a frappe_docker commit so the ERPNext image tag cannot drift.
set -euo pipefail

cd "$(dirname "$0")"

# frappe_docker commit checked 2026-12-24; its pwd.yml pins frappe/erpnext:v16.64.0
FRAPPE_DOCKER_REF="${FRAPPE_DOCKER_REF:-a65dfa2b26ba2cf1d6ea99a0af158a9519d9ee1d}"
COMPOSE_FILE="pwd.yml"
PROJECT="erpagent"

if [ ! -f "$COMPOSE_FILE" ]; then
  curl -fsSL "https://raw.githubusercontent.com/frappe/frappe_docker/${FRAPPE_DOCKER_REF}/pwd.yml" -o "$COMPOSE_FILE"
fi

# Pull each distinct image once, one at a time. pwd.yml uses the same ERPNext image for
# 8 services; letting `up` pull them in parallel unpacked every layer 8 times with the
# containerd image store and filled the 32 GB disk (see docs/ENVIRONMENT.md).
for image in $(docker compose -p "$PROJECT" -f "$COMPOSE_FILE" config --images | sort -u); do
  docker pull --quiet "$image"
done

docker compose -p "$PROJECT" -f "$COMPOSE_FILE" up -d --pull never

echo "Waiting for site creation (create-site container)..."
if ! docker compose -p "$PROJECT" -f "$COMPOSE_FILE" wait create-site; then
  docker compose -p "$PROJECT" -f "$COMPOSE_FILE" logs --tail 50 create-site
  echo "create-site failed; see logs above" >&2
  exit 1
fi
docker compose -p "$PROJECT" -f "$COMPOSE_FILE" ps
