#!/bin/sh
set -euo pipefail

export SOURCE_DATE_EPOCH=0

image_id_file=$(mktemp)

# NOTE: requires a containerd image store
# See https://github.com/moby/buildkit/blob/v0.11.6/docs/build-repro.md
# rewrite-timestamp=true don't work, see https://github.com/moby/buildkit/issues/4230
docker buildx build --no-cache --progress=none --iidfile "${image_id_file}" --output type=image,name=test --load .

image_id=$(cat "${image_id_file}" && rm -f "${image_id_file}")
docker inspect "$image_id" | jq -r '.[0] | { "id": .Id, "created": .Created, "layers": .RootFS.Layers }'
