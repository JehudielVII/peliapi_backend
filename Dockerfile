FROM ghcr.io/puppeteer/puppeteer:latest

# Cambiar a usuario root para instalar FFmpeg (necesario para el backend)
USER root
RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*

# Crear directorio de la app
WORKDIR /usr/src/app

# Cambiar permisos para el usuario pptruser (creado por la imagen de puppeteer)
RUN chown -R pptruser:pptruser /usr/src/app

# Cambiar de nuevo al usuario sin privilegios
USER pptruser

# Copiar package.json
COPY --chown=pptruser:pptruser package*.json ./

# Instalar dependencias
RUN npm install

# Copiar el resto del código fuente
COPY --chown=pptruser:pptruser . .

# Exponer el puerto
EXPOSE 5555

# Comando para iniciar la aplicación
CMD ["npm", "start"]
