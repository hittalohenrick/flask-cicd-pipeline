# 1. Imagem base: Começamos com uma imagem Python oficial e leve.
# 'slim' significa que ela tem apenas o necessário para rodar Python.
FROM python:3.11-slim

# 2. Diretório de trabalho: Define onde o código vai ficar dentro do container.
WORKDIR /app

# 3. Instalação de dependências:
# Copiamos apenas o requirements.txt primeiro. Isso otimiza o cache do Docker.
# Se o código mudar, mas os requisitos não, essa etapa não precisa ser refeita.
COPY requirements.txt .

# Rodamos o pip para instalar as dependências.
# '--no-cache-dir' ajuda a manter a imagem final menor.
RUN pip install --no-cache-dir -r requirements.txt

# 4. Código da aplicação: Copiamos o restante dos arquivos do nosso projeto.
COPY . .

# 5. Exposição de porta: Informamos ao Docker que nossa aplicação vai usar a porta 5000.
EXPOSE 5000

# 6. Comando de inicialização: O que o container deve fazer quando iniciar.
# Usamos gunicorn para servir nossa aplicação Flask.
# '--bind 0.0.0.0:5000' faz a aplicação escutar em todas as interfaces na porta 5000.
# 'app:app' diz ao gunicorn para procurar o objeto 'app' dentro do módulo 'app.py'.
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]