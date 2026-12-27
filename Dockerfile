FROM nginx:alpine
COPY index.html sw.js manifest.webmanifest board.jpg /usr/share/nginx/html/
COPY ["assets", "/usr/share/nginx/html/assets/"]
EXPOSE 80
