FROM php:8.2-apache

# Instala as dependências do PHP e o GIT
RUN apt-get update && apt-get install -y \
    libpng-dev libzip-dev libicu-dev libsodium-dev git \
    && docker-php-ext-configure intl \
    && docker-php-ext-install gd zip intl mysqli sodium \
    && echo "max_input_vars = 5000" > /usr/local/etc/php/conf.d/moodle-custom.ini

# Sai da pasta html para não apagar o chão que estamos pisando
WORKDIR /var/www

# Apaga a pasta vazia, clona o código oficial do Moodle e ajusta as permissões
RUN rm -rf html \
    && git clone -b MOODLE_405_STABLE --depth=1 https://github.com/moodle/moodle.git html \
    && mkdir -p /var/www/moodledata \
    && chown -R www-data:www-data /var/www/html /var/www/moodledata

# Volta para a pasta do site para o Apache funcionar direito
WORKDIR /var/www/html