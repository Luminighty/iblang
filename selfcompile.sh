#!/bin/bash
ib --entry=./src/main.ib --out=./bin/ib --cc-flags="-g" && \
./bin/ib --entry=./src/main.ib --out=./bin/main

