DOCKER_REGISTRY ?= registry.cn-shanghai.aliyuncs.com
DOCKER_REPO     ?= $(DOCKER_REGISTRY)/uzxmx/openresty
DOCKER_TAG      ?= latest

.PHONY: build image_push push

build:
	@HTTPS_PROXY=$(DOCKER_HTTP_PROXY) docker buildx build --platform linux/amd64 -t "$(DOCKER_REPO):$(DOCKER_TAG)" \
		-f Dockerfile .

define docker_push
if test "$(DOCKER_USERNAME)" = "" ; then echo "DOCKER_USERNAME must be set"; exit 1; fi
if test "$(DOCKER_PASSWORD)" = "" ; then echo "DOCKER_PASSWORD must be set"; exit 1; fi
docker login -u "$(DOCKER_USERNAME)" -p "$(DOCKER_PASSWORD)" "$(DOCKER_REGISTRY)"
docker push "$(DOCKER_REPO):$(DOCKER_TAG)"
endef

image_push:
	@$(docker_push)

push: build
	@$(docker_push)

# Launch a container to run the image, which can be used as a smoke test.
run:
	@echo The server will be listening at localhost:80
	@docker run --rm \
		-e TZ=Asia/Shanghai \
		--mount type=bind,source="$(PWD)/test/conf.d",target=/etc/nginx/conf.d \
		--mount type=bind,source="$(PWD)/test/include.d",target=/etc/nginx/include.d \
		--mount type=bind,source="$(PWD)/test/site",target=/site \
		--mount type=bind,source="/tmp/GeoLite2-City.mmdb",target=/GeoLite2-City.mmdb \
		-p 80:80 "$(DOCKER_REPO):$(DOCKER_TAG)"
