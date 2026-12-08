# Etapa 1: instala las dependencias (psycopg2 se compila y necesita gcc)
FROM python:3.10-slim-bookworm AS build
WORKDIR /build
RUN apt-get update && apt-get install -y --no-install-recommends gcc libc6-dev libpq-dev
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# Etapa 2: imagen final, sin compiladores y sin root
FROM python:3.10-slim-bookworm
ENV PYTHONUNBUFFERED=1
RUN apt-get update \
    && apt-get install -y --no-install-recommends libpq5 \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --create-home --uid 1000 app
WORKDIR /app
COPY --from=build /install /usr/local
COPY . .
USER 1000
EXPOSE 8000
ENTRYPOINT ["./entrypoint.sh"]
