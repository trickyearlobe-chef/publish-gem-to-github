FROM ruby:3.4.8-alpine

RUN apk add --no-cache git

RUN set -x \
  && gem install bundler:2.3.27 keycutter

COPY LICENSE README.md /

COPY entrypoint.sh /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
