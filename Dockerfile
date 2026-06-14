FROM php:8.5.6-cli

# Define o fuso horário do container
ENV TZ=America/Sao_Paulo

# Instala dependências úteis para estudos
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    zip \
    curl \
    tzdata \
    libzip-dev \
    libonig-dev \
    libxml2-dev \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
    && echo $TZ > /etc/timezone \
    && docker-php-ext-install \
    pdo \
    pdo_mysql \
    mysqli \
    mbstring \
    zip \
    xml \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Configura o fuso horário do PHP para Brasília
RUN echo "date.timezone = America/Sao_Paulo" > /usr/local/etc/php/conf.d/timezone.ini

# Instala o Composer globalmente
COPY --from=composer:latest /usr/bin/composer /usr/bin/composer

# Define o diretório de trabalho
WORKDIR /app

# Mantém o container rodando por padrão
CMD ["php", "-a"]
