#!/bin/bash

# TODO: detect if the container already exists or if we want to force its rebuild
podman build -t opentitan -f util/container/Dockerfile .

mkdir --parents "${HOME}/.cache/bazel"
podman run -t -i \
  --userns "keep-id" \
  --volume "$(pwd):/home/dev/src:rw,z" \
  --volume "${HOME}/.cache/bazel:/home/dev/.cache/bazel:rw,z" \
  --env DEV_UID=$(id -u) --env DEV_GID=$(id -g) \
  opentitan:latest \
  bash
