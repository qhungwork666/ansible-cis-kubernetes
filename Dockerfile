FROM alpine:3.24.4

RUN apk update \
    && apk add --no-cache \
        bash \
        ansible \
        openssh-client \
    && rm -rf /var/cache/apk/*

WORKDIR /ansible-cis-k8s
COPY . /ansible-cis-k8s/
