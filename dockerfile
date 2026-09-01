FROM postgres:15-alpine

ENV POSTGRES_DB=nexus_verde_db
ENV POSTGRES_USER=postgres
ENV POSTGRES_PASSWORD=sua_senha_segura

COPY ./init.sql /docker-entrypoint-initdb.d/

EXPOSE 5432