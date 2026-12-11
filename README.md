This project is about adding undelimited as well as delimited continuations and generators(implemented through undelimited continuations) to the compiler from the lecture. In this file I will go over the implementation of **callcc** and **shift/reset**. In **code_changes.md** I go over the changes to the compiler pass by pass.


## call_cc
"Call with current continuation", **call_cc(f)** captures the current continuation(everything else that has to happen after the call), **k**, and calls a handler function **f** with it. When **k** is invoked, the current active continuation is discarded and the captured continuation is resumed instead.

### Type
**call_cc: ((A -> B) -> A) -> A**

Only type **A** has to be type-checked; it has to match the expected type in the expression that **call_cc** is used in. Type **B** can be anything -- intuitively, it represents the output type of the captured continuation, but invoking the continuation doesn't return normally, as it changes the active continuation instead.

### Implementation
We require 2 operations:

1. **Continuation capture**: copy all the stack frames from the **call_cc** frame upwards, store them on the heap, and call the handler function with the created object as an argument.
2. **Continuation invocation**: overwrite the current stack with the stack stored in a continuation object, and resume execution right after the corresponding call to **call_cc**.

We proceed as follows:

1. **parse**: Plaintext **call_cc(f)** gets parsed in a new AST node, **ECallCC(f: Expr)**.
2. **typechecking**: Typecheck the AST node as described above. Additionally, calls to continuation objects change from `CallType.NORMAL` to `CallType.CONTINUATION` 
3. **generators**: Adds necessary functions to support generators when present in source code, but also adds the internal **\_\_\_callcc\_\_\_** function.
4. **shrink**: **ECall()** nodes with `CallType.CONTINUATION` get translated into **EInvokeCont()**
4. **reveal_functions**: Translate **ECallCC(f)** into **ECall(EFunRef("\_\_\_callcc\_\_\_"), [f])**
5. **select**: Translate the **ECaptureCont()** and **EInvokeCont()** nodes from the internal **\_\_\_callcc\_\_\_** function.
6. **continuation_helpers**: Add a **callcc_cleanup** label to jump to after continuation invocation.

The internal **\_\_\_callcc\_\_\_** does the following:

1. Call **ECaptureCont()** and store it in a variable **k**
2. Make an **ELambda** which captures **k**, takes **x** as an argument, and calls **EInvokeCont(k, x)** when invoked.
3. Call the handler function **f** with the lambda as argument.

Since **\_\_\_callcc\_\_\_** is within a **ECall** node, it creates a stack frame when called. Then, **ECaptureCont** takes the **sp** and **fp** of this stack frame and calls a C runtime function **rt\_capture\_cont**, which does a *memcpy()* of the region between **gc\_stack\_begin** and **sp**. It then integrates it into a heap object, adds a gc pointer tag, and returns it -- which then gets stored in the continuation variable **k**.

When invoking **k**, we are inside the lambda stack frame, which simply calls **EInvokeCont(k, x)**. It does the following:

1. Call C runtime function **rt\_create\_trampoline** with the current **sp** and **k** as arguments. This compares the active sp and stored sp and returns the lower one(i.e. the bigger stack), with the current **sp** being then set to it. This is necessary, as the active stack when **k** is invoked can be smaller than the stored stack in **k** -- since we're doing a *memcpy* from a C function in the next step, we do not want to overwrite the stack frame of the runtime function.
2. Call **rt\_invoke\_cont** with **k** and **x** as arguments -- it creates its stack frame under **sp** and does a *memcpy()* of the stored stack onto the active stack -- i.e. between **fp** of the runtime function and **gc\_stack\_begin**. It then copies **x** and returns updated object.
3. We return back into the code of **EInvokeCont** -- make a **jmp** to **callcc\_cleanup** label which sets **sp** and **fp** to the ones from **a0**(which has the continuation object currently), sets **a0** to **x** and makes a **jmp** to **callcc\_conclusion**. Since **fp** is set correctly to correspond to **callcc**'s stack frame, we can safely get **ra** and **prev\_fp** from **-8(fp)** and **-16(fp)** respectively and resume execution as normal.


## shift/reset
A version of delimited continuations. **reset(f)** sets a *delimiter* and calls its handler **f**. When within it we call **shift(g)**, we capture the continuation only up to the delimiter, rewind back to **reset** and call **g** with the captured continuation as argument. In this way, we reify everything that happens between **reset** and **shift**.

### Type
 Typing *shift/reset* is difficult. Technically, their types are:

 **reset: (Unit -> A) -> A**   
 **shift: ((B -> A) -> A) -> B**

 However, type **A** in a *shift/reset* pair has to match -- whereas a  shift doesn't have to be syntactically enclosed inside a reset. We need a way to track a *shift/reset* pair, and a possible solution is to use *Answer Types*.   

 A corresponding type system is described in **O. Danvy and A. Filinski. 1989.
A Functional Abstraction of Typed Contexts.
Technical Report 89/12, DIKU, University of Copenhagen.**, which was implemented in the typechecker.

### Implementation
We require 3 operations:

1. **Setting the delimiter**: set a delimiter on the stack frame of **reset**
2. **Continuation capture**: on call to **shift**, store the stack frames between it and the nearest delimiter on the heap, and call the handler function with the created object.
3. **Continuation invocation**: append the stored stack to the current stack, re-establish the call-chain and resume execution from where **shift** was called.

In the compiler passes we have:

1. **parse**: Plaintext calls **reset(f)** and **shift(g)** get translated in AST nodes **EReset(f: Expr)** and **EShift(g: Expr)**
2. **generators**: when *shift/reset* usage detected, add internal functions **\_\_\_reset\_\_\_**, **\_\_\_shift\_\_\_**, **\_\_\_shift\_handler\_trampoline\_\_\_**, **\_\_\_invoke\_delim\_cont\_\_\_**. Mostly empty at this point, added so that the compiler adds the assembly labels.
3. **continuation\_helpers**: add the assembly code for the internal functions.

On call to **reset**, we create the stack frame for the internal **\_\_\_reset\_\_\_** function. This does the following:

1. Call C function **rt\_push\_delimiter** which adds an object of type **reset\_context** to the runtime list **rt\_reset\_context**, handled by the runtime. This takes the **sp** and **fp** of the **reset** stack frame. 
2. In addition, the object takes a **ra** -- which is the address of the label **\_\_\_reset\_resume\_\_\_**, which contains code for popping a delimiter object. 
3. Call the handler function given to **reset**
4. After the call returns, **jmp** to **\_\_\_reset\_resume\_\_\_**, which pops the delimiter and then proceeds to **\_\_\_reset\_conclusion\_\_\_**

Note that according to *shift/reset* semantics, a delimiter gets placed not only by **reset** by also when invoking a continuation -- in that case, **boundary\_ra** inside the delimiter objects points to the "resume" label of the continuation\_invocation stack frame.


On call to **shift**, we create the stack frame for the internal **\_\_\_shift\_\_\_** function. This does the following:

1. Call C function **rt\_capture\_delimited\_cont**. This takes the **sp, fp** and **ra** of the **shift** frame. This copies over the stack between the **sp** in the nearest *delimiter* object, and the given **fp**. Additionally, we calculate and store the frame sizes of the captured frames. **ra** points to the code right after the call to **shift**, so we store it to **jmp** to the correct place on invocation.
2. We set **sp** and **fp** to the ones from the nearest **reset** delimiter, therefore discarding the stack up to that point.
3. **shift** received the handler function as arguemtn -- we put it in **a1** and make a standard **Call** to the internal function **\_\_\_shift\_handler\_trampoline\_\_\_**, which creates its own stack frame right under the stack frame of **reset**.
4. We extract **boundary\_ra** from the nearest delimiter object and store it in **-8(fp)**, where by convention the **ra** of the current stack frame is stored and to where we jump to afterwards. This **boundary\_ra** points to, as described previously, a "cleanup" label where the delimiter object gets popped and then jumps to the corresponding **conclusion** label.
5. Call the handler function

On continuation invocation, we create the stack frame for the internal **\_\_\_invoke\_delim\_cont\_\_\_** function, which does the following:

1. Push a delimiter object with the **sp, fp** of current stack and **boundary\_ra** set to the label **\_\_\_invoke\_delimited\_cont\_resume\_\_\_**
2. Append the stored stack below the current stack frame
3. Each stack frame has the **fp** of the previous stack frame stored in **-16(fp)** -- which gets loaded during each function's **conclusion**. The **fp**s are however absolute locations, which in the restored stack frames point to the locations as they were when the stack was first captured. The continuation can be invoked from anywhere, however, so we need to adjust these stored **fp**s to point to the correct locations at the time of invocation. We can do this as we have stored in the continuation object the frame sizes of the stack frames, and we know the **sp** of the bottom-most frame.
4. Stack is now: *invoke\_delim\_cont*; *frame_1* ... *frame_n*. We need to connect *frame_1* to *invoke\_delim\_cont*. We set the **ra** inside *frame_1* (e.g. -8(fp)) to the label **\_\_\_invoke\_delimited\_cont\_resume\_\_\_**, and the **fp** of *frame_1* to current **fp**.
5. Set **sp** and **fp** to the ones of bottom-most frame, set **a0** to **x**(i.e. invocation argument) and jump to **shift\_ra** from the continuation object.