FROM node:22-alpine AS build

WORKDIR /app

ARG VITE_API_BASE_URL
ARG VITE_STORAGE_BASE_URL
ARG VITE_SUPPORT_EMAIL
ARG VITE_SIGNALING_URL

ENV VITE_API_BASE_URL=$VITE_API_BASE_URL
ENV VITE_STORAGE_BASE_URL=$VITE_STORAGE_BASE_URL
ENV VITE_SUPPORT_EMAIL=$VITE_SUPPORT_EMAIL
ENV VITE_SIGNALING_URL=$VITE_SIGNALING_URL

COPY web/package.json web/package-lock.json ./
RUN npm ci

COPY web/ .
RUN npm run build

FROM nginx:alpine
COPY --from=build /app/dist /usr/share/nginx/html

# Copy APK download file if it exists
COPY download/ /usr/share/nginx/html/downloads/

COPY docker/nginx/web.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
