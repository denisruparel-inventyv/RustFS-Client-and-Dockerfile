FROM rust:1-alpine AS build
RUN apk add --no-cache musl-dev
# rc = RustFS Rust CLI (crate: rustfs-cli)
RUN cargo install rustfs-cli --locked --root /out

FROM alpine:3.20
RUN apk add --no-cache \
      bash \
      ca-certificates \
      curl \
      wget \
      jq \
      yq \
      bind-tools \
      busybox-extras \
      netcat-openbsd \
      iputils \
      traceroute \
      mtr \
      iproute2 \
      openssl \
      procps \
      less \
      vim \
      tzdata \
 && adduser -D -u 1000 -s /bin/bash rcuser
COPY --from=build /out/bin/rc /usr/local/bin/rc
USER 1000
WORKDIR /data
CMD ["sleep", "infinity"]
