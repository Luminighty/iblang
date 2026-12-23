
# implicit abort
```
playground/main.ib:30:3: error: implicit declaration of function ‘abort’ [-Wimplicit-function-declaration]
playground/main.ib:1:1: note: include ‘<stdlib.h>’ or provide a declaration of ‘abort’
  +++ |+#include <stdlib.h>
    1 | pub extern printf(c: *char, ...): i32
```

Unlikely to happen, but if a project does not add extern abort(), but uses an enum match (which inserts an abort), then I get this error

# Duplicate Imports/Symbols
const math = import "@stdlib"
const math = import "./math.ib"


# Array Decay during vardecl
This does not work in C
```ib
let ints: *i64 = [1, 2, 3];
```

This works in C
```ib
let systems = [ player, enemy, item, null ];
let systems: *System = systems;
```
