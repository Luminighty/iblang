## TODO
- [ ] BUG: Pointer error
    - [ ] Prevent &/* unary ops with literals(non-addressable things)
          This can be fixed with L/RValues I think?
    - [ ] Lvalues/Rvalues
- [ ] Clean up all TODO items
- [X] Add support for binary/hexa numbers
- [ ] ""Default Promotions"" (used for varargs casts)
- [ ] Fix Sourcemap issue on selfhosted version
- [ ] Tests
    - [X] AssignBit ops
    - [X] Auto-deref
    - [X] Globals
    - [O] Arrays
    - [O] Multi-dimensional array
    - [O] Array Decay
- [ ] Codegen Tests
    - [ ] Test runner
        Run whole compilation
        Execute
        Compare outputs
    - [ ] Rust Tests
- [ ]
   `foo.non_existent_field.length as int` segfaults (or any other casting of error values)


## Improvements
- [ ] Symbol aliasing/reexporting <3
    (Rust version does not have it, but would be SO nice (symbol::symbol::Symbol vs symbols::add|symbol::Symbol ))
    Also `pub const NodeIdx = int;`
    Maybe `pub use NodeIdx = int;` would be easier to parse though? It's hard to say
- [?] keyword as identifier
    - [ ] allows for things like let if = abc;
    - [ ] Update consume_ident to convert keywords into their identifiers 
- [ ] Improve Error reporting
    - [ ] Maybe support multiple spans
    - [ ] Custom messages based on context
        Turn enums into functions to with context args
- [ ] Report unused Symbols as warnings (Skip underscore and add flag to error or disable warnings)
    - [ ] Recursive unused checking?
- [ ] ConstExpr init
    - [ ] This could wait until JIT execution in place
    - [ ] Binary
    - [ ] Array
    - [ ] ObjectInit
- [ ] consume varargs
    - [ ] I can pass varargs to extern fns (`printf`), but I cannot read it from my own code
        Potentially box them in a `struct Any { type: Type, value: *any }` once supported
        Maybe I could support "by literal" passing first (ptr, number, float only first)

## Low prio
- [X] TreeSitter Fixes
    - [X] Object Init with path
    - [X] Object Zero Init
    - [X] Object init with only keys `Foo { bar }` form over `Foo { bar: 123 }`
    - [X] Path types err::Errors
    - [X] pub const BLUE = "\x1b[1m\x1b[34m";
    - [X] Enum variants col;
    - [X] CONSTANTS

