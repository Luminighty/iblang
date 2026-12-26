## iblang

Self Hosted version status:
 - [X] Run modes/Args
 - [X] Test Runner
 - [X] Lexer
 - [X] AST
 - [X] Recursive Parsing
 - [X] Common Error Storage
 - [X] Symbol Table
 - [X] Unit Tests
 - [O] LSP (IN PROGRESS)
   - Catches AST errors
 - [X] Snapshot testing
 - [X] Typechecking
 - [X] Stdlib include
 - [X] Code Gen into C
 - [ ] JIT/VM Runner

### Features to add

- [ ] Change typeident to `left to right`
    `[2][3]Foo`
    `[2]*int`
- [X] Symbol Reexporting
- [X] TypeDef
        ```ib
        const Units = vec::Vec<Unit>
        const System = fn(game: *Game): void
        ```
- [ ] Anonymous Types (inline types)
- [X] Include utils into separate stdlib modules
- [ ] "Methods": vec::get(&v, i) -> v.get(i)
- [ ] Optional Args + Kvargs
        ```ib
        fn foo(abc: int, bar: int = 123, baz: Vec2 = { x: 2, y: 5 });
        foo(abc=52, bar=123, baz=Vec2{ x: 2, y: 5 });
        ```
- [ ] Comptime Generics/Parapoly (See below)

#### Generics

consider JAI's approach, where the first (or all?) occurences are marked with a $ token
```ib
fn push(vec: *Vec($T), item: T): *T {}
fn new($T): *Vec(T) {}A
fn array($size: int, value: int): [$size]int {}

// used as
let v = vec::new(int);
vec::push(v, 10);
let arr: [10]int = array(10, 20);
```

```ib
fn new(const T: typeident): Vec(T) {}
fn push(const T: typeident, vec: *Vec(T), item: T): *T {}

// I prefer
let vec = vec::new(int);
// Over
let vec = vec::new(int)();
```

### Ideas

#### Auto-ref
Maybe in case of functions it could make sense

I think for "lua style methods", auto-refing could make a lot of sense
```
let v = vec::new<Foo>();
v.push(foo);         // <--- would be okay
vec::push(v, foo);   // <--- I don't like this
```
But I think the rest should be explicit?

### Maybe nice, but think more about it
- [ ] Fat Enums
- [ ] Flags (bit flag enum)
- [ ] Slices
