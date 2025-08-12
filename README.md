# Docker image for openresty

This docker image bundles with custom openresty packages.

## Development

For developers in China, when it's slow to download alpine packages, you can use
a mirror e.g. `mirrors.aliyun.com`.

```
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories \
  && apk add --no-cache ... \
  && ... \
  && apk del ...
```

## Ref

* https://cloud.tencent.com/developer/article/2226223
