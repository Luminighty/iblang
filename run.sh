#!/bin/bash
ib --entry=./src/main.ib --out=./bin/ib --cc-flags="-g" && \
./bin/ib --debug-lexer --debug-ast --entry=./playground/main.ib --out=./bin/playground && \
# ./bin/ib --debug-typecheck --debug-ast --entry=./playground/main.ib --out=./bin/playground && \
# ./bin/ib --debug-typecheck --entry=./playground/main.ib --out=./bin/playground && \
# ./bin/ib --entry=./playground/main.ib --out=./bin/playground && \
./bin/playground

