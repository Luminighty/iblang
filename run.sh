#!/bin/bash
ib --entry=./src/main.ib --out=./bin/ib && \
./bin/ib --entry=./playground/main.ib --out=./bin/playground && \
./bin/playground

