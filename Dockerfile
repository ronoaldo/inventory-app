# Estágio 1: Use uma imagem oficial e leve do Python como imagem base.
# https://hub.docker.com/_/python
FROM python:3.11-slim

# Define o diretório de trabalho no contêiner
WORKDIR /app

# Impede o Python de gravar arquivos .pyc no disco
ENV PYTHONDONTWRITEBYTECODE 1
# Garante que a saída do Python seja enviada diretamente para o terminal sem buffer
ENV PYTHONUNBUFFERED 1

# Copia o arquivo de dependências para o contêiner
COPY requirements.txt .

# Instala as dependências
RUN pip install --no-cache-dir -r requirements.txt

# Copia o restante do código do aplicativo para o contêiner
COPY . .

# Expõe a porta em que o aplicativo é executado
EXPOSE 8080

# Comando para executar o aplicativo usando Gunicorn
CMD ["gunicorn", "--bind", "0.0.0.0:8080", "app:app"]