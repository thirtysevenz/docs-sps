FROM python:3.11-slim AS builder

WORKDIR /app

RUN pip install --no-cache-dir zensical

COPY . /app/

RUN sed -i 's|\${SITE_URL}|https://sps.splinterlands.com/|g' mkdocs.yml && zensical build

FROM nginx:alpine

COPY --from=builder /app/site /usr/share/nginx/html

COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
