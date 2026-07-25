FROM alpine:latest

LABEL org.opencontainers.image.source="https://github.com/infobarbosa/cassandra-gerador-esquema-infobarbank"
LABEL org.opencontainers.image.description="Cria e carrega a keyspace Cassandra infobarbank, caso de uso das aulas de modelagem de dados."
LABEL org.opencontainers.image.licenses="MIT"

# Instalar dependências
RUN apk add --no-cache \
    python3 \
    py3-pip \
    build-base \
    libev-dev \
    python3-dev

# Instalar bibliotecas Python necessárias
COPY requirements.txt /app/requirements.txt
RUN pip3 install --break-system-packages -r /app/requirements.txt

# Copiar o script para o diretório de trabalho
COPY infobarbank.py /app/infobarbank.py

# Definir o diretório de trabalho
WORKDIR /app

# Comando para executar o script
CMD ["python3", "infobarbank.py"]
