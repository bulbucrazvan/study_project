This file contains notable changes made to the codebase. Passes that were not mentioned simply pass down new AST nodes without significant logic.

## Pass 1 - Parser
### AST Changes
- Added `EList(elements)`, `ECallCC(f)`, `EYield(val)`, `EReset(f)` and `EShift(f)` nodes
- Changed ETupleAccess to EObjectAccess to represent `obj[index]` where object is either a list or tuple and index - any Expr
- Added `Lhs = LId | LSubscript` to be used in `SAssign` instead of just an `Id`
### Pass Changes
Mainly added implementation for the new AST nodes.
- list type: `list[Type]`
- Generator type: `Generator[input_type, output_type]`

## Types
Introduced:
- Helper enums: `CallType`, `ObjectType` and `PrintType`
- `TVar(Id)` for type variables.
- `TCont(in_ty)` for full, undelimited continuations
- `TDelimCont(in_ty, out_ty, answer_ty_in, answer_ty_out)` for delimited continuations
- `TGenerator(in_ty, out_ty, answer_ty_in, answer_ty_out)` for generator types
- Added input and output answer types to `TCallable`

## Type Checker
Rewrote the typechecker to first generate all the constraints and then try to solve them, the program being correct if no constraints left unsolved. This allows for much fewer type annotations required and for more complete error messages.

The type system is based on the work of Danvy & Filinski in `Danvy, O., Filinski, A.: A Functional Abstraction of Typed Contexts. Technical Report 89/12, DIKU, University of Copenhagen (July 1989)`.

### Constraints
Base constraint class `Constraint(source: list[Stmt | Expr])`, with `source` being a stack of the expressions/sub-expressions that led to the constraint(for error messages).

Two main constraint subtypes:

1. Equality constraints: `Eq(lhs: Type, rhs: Type)`
2. Other constraints/class constraints, such as simple ones: `Printable(type)`, `Indexable(type)`;
or more complex ones such as `FunctionCall` that can generate additional constraints during constraint solving.

### Flow
1. `type_check()`: no changes
2. `type_declare_def()`: the `TCallable` types for the declared functions get fresh type variables for the answer types.
3. `type_declare_class()`: added fresh type variables for the answer types of the constructor function
4. `type_check_def()`: call `type_check_stmts()` with the starting answer type being the function's input answer type. At the end, update the context with the substitution found, to update the answer types of functions
5. `type_check_stmts()`: starting with an input answer type, loop through the statements while feeding in the computed output answer type of current statement to the input answer type of next statement
6. `type_check_stmt()`: generate constraints for statements
7. `type_check_expr()`: generate constraints for expressions
8. `resolve_constraints()`: after the constraints for a function body have been generated, try to resolve them, terminating the program if there are unsolved constraints.

All generated constraints have to follow the typing rules presented in the paper.

## Pass 2 - Resolve
Simple pass meant to split AST nodes that have different implementations based on the types (such as `x + y` where `x` and `y` can be integers or lists) into different AST nodes for further processing.

In our case:
- `SPrint(x)` split into `SPrint` and `SPrintList
- `EOp2(x, +, y)` turned into `EListAddition(x, y)` in case `x, y` are lists
- `EObjectAccess(x, index, x_ty)` split into `ETupleAccess()` or `EListAccess()`

## Pass 3 - Add Generators
Pass meant to process the generator functions and add the internal functions that implement the generator functionality using undelimited continuations if necessary.

A generator function has the form: `def foo(param1, param2) -> TGenerator[in_ty, out_ty]`. Calling it, as in `gen = foo(x, y)` assigns to `gen` an instance of the generator, which can later be used as `out = gen(in)` where `out: out_ty` and `in: in_ty` of the generator function. 

The internal function `___make_gen___` takes a generator function(`foo`) and its arguments, creates the necessary state for the generator functionality and returns a lambda `lambda x: step(x)` that steps through the generator with the given input value `x`.

As a result, a call to `foo` has to be converted to a call to `___make_gen___` with a modified `foo` and the current arguments. `foo` is modified as following:

1. Its parameters are changed to `_yield_`, a function part of the generator functionality which invokes a continuation to jump back to the caller code; and `_params_`, a tuple storing the arguments passed to `foo`. For example, `foo(arg1, arg2)` gets translated to `foo(_yield_, _params_ = (param1, param2))`
2. Inside the body of `foo`, every reference to one of its argument gets translated into an access inside `_params_` at the corresponding index, done by first making a map of the arguments to their indices, e.g. `map = {arg1: 0, arg2: 1}`.

The pass iterates through the program functions, making the aforementioned modifications when it encounters a generator function while also storing its name in a global list. The list then gets passed to the next pass, `shrink`, which changes calls to the functions inside the list to calls to `___make_gen___`.

In addition, add the necessary internal functions for delimited continuations in case `shift/reset` usage is detected.

## Pass 4 - Shrink
New changes mainly address splitting `ECall(f, args, call_type)`:

1. If `f` is a generator, calls `___make_gen___` instead 
2. If `f` is an undelimited continuation, changes node to `EInvokeCont` instead
3. If `f` is a delimited continuation, changes call to `___invoke_delimited_cont___` instead.
4. Additionaly, `EYield()` gets changed to a call to `_yield_` instead.

No noteworthy functionality otherwise.

## Pass 10 - Alloc
Added code to handle lists:

- List instantiation gets handled the same as tuples
- List access gets translated into code that also does runtime boundary checking
- List addition gets translated into code that creates a new list of required size and iteratively copies the elements of the 2 lists to the sum list, at runtime.

## Pass 13 - Select
Added following cases:

- `EPrintList`: calls runtime C function with given list
- `EAllocate`: since the length of a list doesn't need to be given as a constant, and normal integers are 63-bit, we need a new case where the 63-bit list length is first translated into a 64-bit integer.
- `ECaptureCont`: calls runtime C function and returns tagged continuation object
- `EInvokeCont`: invokes continuation object, further comments in the code
- `EListAccess`: similar logic to `ETupleAccess`, but now the index is in a variable rather than a constant

## Register Allocation
- Existing functionality to spill all callee-saved registers for the `main` function was also extended to calls to `___callcc___`.
- Additionally, fixed a bug where the live variables during garbage collection weren't actually spilled.

## Pass 15 - Optimize
- Fixed a bug where certain scenarios like a function consisting of only a `while True` loop didn't have an end label causing the compiler to crash.

## Pass 17 - Continuation Helpers
The implementation for the internal functions to support delimited continuations. Further comments are in the code.

