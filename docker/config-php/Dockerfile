FROM php:8.2-fpm-alpine

RUN set -eux; \
    apk update; \
    apk add --no-cache \
    bash \
    icu-dev \
    libzip-dev \
    curl \
    git \
    tzdata \
    oniguruma-dev \
    libpng-dev \
    libjpeg-turbo-dev \
    freetype-dev \
    postgresql-dev \
    mariadb-connector-c-dev; \
    \
    # Configure GD extension
    docker-php-ext-configure gd \
    --with-jpeg=/usr/include \
    --with-freetype=/usr/include; \
    \
    # Install PHP extensions
    docker-php-ext-install -j$(nproc) \
    pdo \
    pdo_mysql \
    pdo_pgsql \
    mysqli \
    gd \
    intl \
    zip \
    opcache; \
    \
    # Clean up
    apk del --no-cache \
    freetype-dev \
    libpng-dev \
    libjpeg-turbo-dev \
    icu-dev \
    libzip-dev; \
    rm -rf /var/cache/apk/*

# Set timezone from build arg (optional)
ARG APP_TIMEZONE=Europe/Kyiv
RUN ln -snf /usr/share/zoneinfo/${APP_TIMEZONE} /etc/localtime && echo ${APP_TIMEZONE} > /etc/timezone

# Set working directory
WORKDIR /var/www/html

# Use www-data user for security
RUN chown -R www-data:www-data /var/www && \
    chmod -R 755 /var/www

USER www-data

CMD ["php-fpm"]
