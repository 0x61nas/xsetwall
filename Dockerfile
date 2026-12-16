FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS builder

RUN apk add --no-cache \
    build-base \
    libx11-dev \
    bash \
    && rm -rf /var/cache/apk/*

WORKDIR /src

COPY xsetwall.c stb_image.h x ./

RUN ./x build

FROM alpine:3.25.1@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e AS runner

RUN apk add --no-cache \
    libx11 \
    && rm -rf /var/cache/apk/*

COPY --from=builder /src/xsetwall /usr/local/bin/xsetwall

CMD ["xsetwall"]