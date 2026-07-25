#! /bin/bash
set -euo pipefail

# A imagem é publicada no GitHub Container Registry, no próprio repositório do
# projeto. Ver instruções de publicação em push-image.sh.
IMAGEM="ghcr.io/infobarbosa/cassandra-gerador-esquema-infobarbank"
VERSAO="${1:-1.0}"

docker build -t "${IMAGEM}:${VERSAO}" -t "${IMAGEM}:latest" .

echo
echo "Imagem construída:"
echo "  ${IMAGEM}:${VERSAO}"
echo "  ${IMAGEM}:latest"
