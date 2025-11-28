FROM node:20 AS build
WORKDIR /app

RUN git clone https://github.com/GiovannCode/OuijaAngular.git .

RUN npm install
RUN npm run build

# Etapa Nginx
FROM nginx:alpine
COPY --from=build /app/dist/cyber-angular/browser /usr/share/nginx/html

EXPOSE 80
