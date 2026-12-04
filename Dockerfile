FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc AS builder

RUN apk add --no-cache \
    build-base \
    libx11-dev \
    bash \
    && rm -rf /var/cache/apk/*

WORKDIR /src

COPY xsetwall.c stb_image.h x ./

RUN ./x build

FROM alpine:3.25.0@sha256:69447917796609cfd4bc55d0e4989e311549510ca3c5ee4eb768e25dce5f78bc AS runner

RUN apk add --no-cache \
    libx11 \
    && rm -rf /var/cache/apk/*

COPY --from=builder /src/xsetwall /usr/local/bin/xsetwall

CMD ["xsetwall"]