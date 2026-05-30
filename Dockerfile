# ================================
# GT-BYTE — Dockerfile
# Imagen base: nginx estable
# ================================

FROM nginx:alpine

# Metadata del proyecto
LABEL maintainer="GT-BYTE Team"
LABEL description="GT-BYTE - Portal de noticias tecnológicas guatemaltecas"
LABEL version="1.0"

# Eliminar la página default de nginx
RUN rm -rf /usr/share/nginx/html/*

# Copiar el sitio web al directorio de nginx
COPY src/ /usr/share/nginx/html/

# Copiar configuración personalizada de nginx
COPY nginx/nginx.conf /etc/nginx/nginx.conf

# Exponer el puerto 80
EXPOSE 80

# Comando para iniciar nginx
CMD ["nginx", "-g", "daemon off;"]
