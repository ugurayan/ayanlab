# AyanLab showroom — React (Vite) build, nginx ile sunum.
# Build (repo kökünden):  docker build -f ayanlab-web/Dockerfile -t ayanlab-web ayanlab-web
# Run:                    docker run --rm -p 8090:80 ayanlab-web   → http://localhost:8090
FROM node:22-alpine AS build
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci
COPY . .
RUN npm run build

FROM nginx:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
EXPOSE 80
