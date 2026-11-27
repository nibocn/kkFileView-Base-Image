FROM ubuntu:26.04

ARG DEBIAN_FRONTEND=noninteractive

ENV LANG=zh_CN.UTF-8 \
    LC_ALL=zh_CN.UTF-8 \
    TZ=Asia/Shanghai

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        curl \
        fontconfig \
        fonts-crosextra-caladea \
        fonts-crosextra-carlito \
        fonts-liberation \
        fonts-liberation2 \
        fonts-noto-cjk \
        fonts-wqy-microhei \
        fonts-wqy-zenhei \
        libreoffice-nogui \
        libreoffice-uiconfig-writer \
        locales \
        openjdk-21-jre-headless \
        tzdata \
    && locale-gen zh_CN.UTF-8 \
    && ln -snf /usr/share/zoneinfo/${TZ} /etc/localtime \
    && echo "${TZ}" > /etc/timezone \
    && java_version="$(java -version 2>&1 | awk -F '\"' '/version/ { print $2; exit }')" \
    && dpkg --compare-versions "${java_version}" ge 21.0.13.1 \
    || { echo "OpenJDK 21.0.13.1 or later is required for CVE-2026-114938" >&2; exit 1; } \
    && fc-cache -f \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*
