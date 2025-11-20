#!/bin/bash

export DATABASE_URL="postgres://postgres:postgres@localhost:5432/postgres"

pg=$(docker run -d --rm -p 5432:5432 -e POSTGRES_PASSWORD=postgres postgres:18)

gleam run -m cigogne up
gleam run -m squirrel

docker stop $pg
