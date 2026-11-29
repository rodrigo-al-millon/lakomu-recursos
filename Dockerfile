# Recursos de La Komu: páginas estáticas (guías y lead magnets) servidas con nginx.
# Se publica en Dokploy (VPS de Hostinger), siguiendo la indicación de Rayyan: Dockerfile + GitHub, nada de zips.
FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY site/ /usr/share/nginx/html/
EXPOSE 80
