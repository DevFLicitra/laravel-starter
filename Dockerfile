FROM php:8.2-cli

RUN apt-get update && apt-get install -y \
    git unzip libzip-dev libonig-dev libxml2-dev \
  && docker-php-ext-install pdo_mysql zip mbstring bcmath xml \
  && pecl install redis \
  && docker-php-ext-enable redis \
  && rm -rf /var/lib/apt/lists/*

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

WORKDIR /var/www/html

EXPOSE 8000

CMD ["sh", "-lc", " \
  if [ ! -f .env ]; then cp .env.example .env; fi; \
  if [ ! -f vendor/autoload.php ]; then composer install --no-interaction --prefer-dist; fi; \
  if ! grep -q '^APP_KEY=base64:' .env; then php artisan key:generate --force; fi; \
  php artisan serve --host=0.0.0.0 --port=8000 \
"]
