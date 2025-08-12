FROM openresty/openresty:1.27.1.2-alpine

# Use mirror for apk package
RUN sed -i 's/dl-cdn.alpinelinux.org/mirrors.aliyun.com/g' /etc/apk/repositories \
  && apk add --no-cache perl libmaxminddb \
  && ln -s /usr/lib/libmaxminddb.so.0 /usr/lib/libmaxminddb.so \
  && opm get anjia0532/lua-resty-maxminddb
