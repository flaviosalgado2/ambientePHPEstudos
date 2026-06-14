# Ambiente PHP para Estudos

Ambiente simples com PHP 8.5.6 CLI rodando em container Docker, ideal para estudar e executar scripts PHP na linha de comando.

## Requisitos

- [Docker](https://www.docker.com/)
- [Docker Compose](https://docs.docker.com/compose/)

## Estrutura do Projeto

```
.
├── Dockerfile
├── docker-compose.yml
├── README.md
└── scripts/
    └── exemplo.php
```

Coloque seus scripts PHP dentro da pasta `scripts/`.

## Como usar

### 1. Iniciar o container

```bash
docker compose up -d
```

### 2. Rodar um script PHP

```bash
docker compose exec php-cli php exemplo.php
```

Ou, para rodar qualquer outro script que você criar na pasta `scripts/`:

```bash
docker compose exec php-cli php nome-do-seu-script.php
```

### 3. Abrir o shell interativo do PHP

```bash
docker compose exec php-cli php -a
```

### 4. Acessar o terminal do container

```bash
docker compose exec php-cli bash
```

### 5. Ver a versão do PHP

```bash
docker compose exec php-cli php -v
```

### 6. Parar o container

```bash
docker compose down
```

## Exemplo de uso

Rodando o script de exemplo incluído no projeto:

```bash
docker compose exec php-cli php exemplo.php
```

Saída esperada:

```
Olá, mundo! Este é um script PHP de exemplo.
Versão do PHP: 8.5.6
Data atual: 14/06/2026 13:43:00
```

## Dicas

- Qualquer arquivo PHP criado na pasta `scripts/` do seu computador estará disponível dentro do container automaticamente.
- O Composer já vem instalado no container, caso queira testar bibliotecas externas.
- As extensões mais comuns (PDO, MySQLi, mbstring, zip, xml) já estão habilitadas.

## Comandos úteis

| Comando | Descrição |
|---------|-----------|
| `docker compose up -d` | Sobe o container em segundo plano |
| `docker compose down` | Para e remove o container |
| `docker compose exec php-cli php nome.php` | Executa um script PHP |
| `docker compose exec php-cli php -a` | Abre o modo interativo do PHP |
| `docker compose exec php-cli bash` | Acessa o terminal do container |
| `docker compose exec php-cli composer --version` | Verifica a versão do Composer |
