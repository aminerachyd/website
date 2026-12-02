FROM docker.io/squidfunk/mkdocs-material:9.6.23 AS builder

WORKDIR /tmp

COPY . /tmp

RUN pip install mkdocs-material mkdocs-awesome-pages-plugin

RUN mkdocs build

FROM nginx:1.29-alpine

COPY --from=builder /tmp/site /usr/share/nginx/html

CMD ["nginx", "-g", "daemon off;"]
