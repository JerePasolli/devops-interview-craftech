# Etapa 1: compila React
FROM node:22-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci
COPY . .
# URL relativa: la misma imagen sirve en cualquier servidor
ENV REACT_APP_API_SERVER=/api/ GENERATE_SOURCEMAP=false
RUN npm run build

# Etapa 2: nginx sirve los archivos estáticos, sin Node
FROM nginx:1.30-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build /usr/share/nginx/html
