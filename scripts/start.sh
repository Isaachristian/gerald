#!/bin/bash

set -e

# install dependencies
podman run \
	-it \
	--volume ./:/home/node/app:z \
	--workdir /home/node/app \
	docker.io/library/node:24-trixie npm i

clear
echo "=========="

# run 
podman run \
	-it \
	--rm \
	--expose 3000 \
	--volume ./:/home/node/app:z \
	--workdir /home/node/app \
	--network host \
	docker.io/library/node:24-trixie node --watch src/index.ts

echo
echo
