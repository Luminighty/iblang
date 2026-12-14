#!/bin/bash

ib --entry=./src/main.ib --out=./bin/ib
./bin/ib --entry=./src/main.ib --out=./bin/ibc --cc-flags=-O3 -v

cp ./bin/ibc /bin/ib
