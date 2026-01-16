FROM nginx:alpine

# Install curl for healthcheck
RUN apk add --no-cache curl

COPY app /usr/share/nginx/html
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

HEALTHCHECK CMD curl --fail http://localhost || exit 1

CMD ["nginx", "-g", "daemon off;"]
