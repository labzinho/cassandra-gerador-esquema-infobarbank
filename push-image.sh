#! /bin/bash
set -euo pipefail

# Publicação no GitHub Container Registry.
#
# Pré-requisitos, uma única vez:
#
#   1. Gerar um Personal Access Token **classic** com o escopo `write:packages`
#      em https://github.com/settings/tokens
#      Token fine-grained não serve: o GHCR não aceita fine-grained para push.
#
#   2. Autenticar:
#      echo $GHCR_TOKEN | docker login ghcr.io -u infobarbosa --password-stdin
#
#   3. Após o primeiro push, tornar o pacote público em
#      https://github.com/users/infobarbosa/packages/container/cassandra-gerador-esquema-infobarbank/settings
#      Pacotes no GHCR nascem privados: sem esse passo, o aluno recebe erro de
#      autenticação ao executar o `docker compose up`.

IMAGEM="ghcr.io/infobarbosa/cassandra-gerador-esquema-infobarbank"
VERSAO="${1:-1.0}"

docker push "${IMAGEM}:${VERSAO}"
docker push "${IMAGEM}:latest"
