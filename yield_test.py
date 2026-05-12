def id_cont(cont: Cont[int]) -> Cont[int]:
    return cont

def step(state: tuple[Cont[int], Cont[int], int], caller_cont_k: Cont[int], fn: Callable[[Callable[[int], int]], int]) -> int:
    state[1] = caller_cont_k
    # print(state[2])
    if state[2] == 1:
        g = state[0]
        # print(15)
        g(110)
    elif state[2] == 0:
        state[2] = 1
        f: Callable[[int], int] = lambda v: gen_step_trampoline(v, state) 
        res = fn(f)
        state[2] = 2
        k = state[1]
        k(res)
    return -1    

def gen_step_trampoline(v: int, state: tuple[Cont[int], Cont[int], int]) -> int:
    m: Callable[[Cont[int]], int] = lambda gen_cont_k: gen_step(state, gen_cont_k, v)
    callcc(m)
    return 0

def gen_step(state: tuple[Cont[int], Cont[int], int], gen_cont_k: Cont[int], v: int) -> int:
    state[0] = gen_cont_k
    k = state[1]
    k(v)
    return 0

def make_gen(fn: Callable[[Callable[[int], int]], int]) -> Callable[[], int]:
    gen_cont = callcc(id_cont)
    caller_cont = callcc(id_cont)
    gen_state = 0
    state: tuple[Cont[int], Cont[int], int] = (gen_cont, caller_cont, gen_state)
    f: Callable[[Cont[int]], int] = lambda caller_cont_k: step(state, caller_cont_k, fn)
    gen: Callable[[], int] = lambda: callcc(f)
    return gen 

def t_yield(y: Callable[[int], int]) -> int:
    i = 0
    if (i > 2):
        y(500 + i)
    else:
        while True:
            y(i)
            i = i + 1
        y(500)
    return 30

m = make_gen(t_yield)
a = 0
while a < 20:
    print(m() + m())
    a = a + 1
print(0)
 
