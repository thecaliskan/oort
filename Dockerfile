ARG OORT_VERSION=8.3
ARG ALPINE_VERSION=3.25
FROM php:${OORT_VERSION}-alpine${ALPINE_VERSION}

# Set Label
LABEL org.opencontainers.image.authors="Emre Çalışkan oort@thecaliskan.com"

# Install PHP extensions
RUN set -eux; \
    apk update --no-cache; \
    apk upgrade --no-cache; \
    apk add --no-cache --virtual .build-deps $PHPIZE_DEPS postgresql-dev brotli-dev icu-dev libzip-dev libssh2-dev libucontext-dev ca-certificates; \
    apk add --no-cache libstdc++ postgresql-libs icu-libs libzip libssh2 libucontext; \
    for ext in "igbinary:igbinary/igbinary:3.2.17RC1" "redis:phpredis/phpredis:latest" "swoole:swoole/swoole-src:latest" "ssh2:php/pecl-networking-ssh2:latest"; do \
        name="${ext%%:*}"; rest="${ext#*:}"; repo="${rest%:*}"; ver="${rest##*:}"; \
        if [ -n "${ver}" ] && [ "${ver}" != "latest" ]; then url="https://github.com/${repo}/archive/refs/tags/${ver}.tar.gz"; else url="$(wget -qO- "https://api.github.com/repos/${repo}/releases/latest" | sed -n 's/.*"tarball_url"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1)"; [ -n "${url}" ] || url="https://github.com/${repo}/archive/refs/tags/$(wget -qO- "https://api.github.com/repos/${repo}/tags?per_page=1" | sed -n 's/.*"name"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' | head -n1).tar.gz"; fi; \
        mkdir -p "/tmp/ext-${name}" && wget -qO- "${url}" | tar -xz --strip-components=1 -C "/tmp/ext-${name}"; \
        cd "/tmp/ext-${name}" && phpize && ( [ "${name}" = "swoole" ] && LDFLAGS="-lucontext" ./configure || ./configure ) && make -j"$(nproc)" && make install && cd / && rm -rf "/tmp/ext-${name}"; \
    done; \
    docker-php-ext-enable igbinary redis swoole ssh2; \
    docker-php-ext-install bcmath ftp intl pcntl pdo_mysql pdo_pgsql zip; \
    apk del --no-network .build-deps; \
    rm -rf /tmp/pear /usr/local/lib/php/test /usr/local/lib/php/doc /usr/local/lib/php/.registry;

# Install composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Set Production INI
RUN cp /usr/local/etc/php/php.ini-production /usr/local/etc/php/php.ini

# Add User
RUN set -eux; \
    addgroup -S -g 10000 oort;  \
    adduser -D -u 1000 -s /bin/sh oort -G oort; \
    rm -rf /var/www/html; \
    chown -R oort:oort /var/www; \
    chmod -R 755 /var/www;

# Set User
USER oort

# Setup working directory
WORKDIR /var/www

# Port Expose
EXPOSE 80

# Add Graceful Stop Signal
STOPSIGNAL SIGTERM

# Add Environment
ARG OORT_VERSION=8.5
ENV OORT_VERSION=${OORT_VERSION:-8.5}
ENV APP_ENV=production
ENV APP_DEBUG=0