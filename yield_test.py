def id_cont(cont: Cont[int]) -> Cont[int]:
    return cont

def step(state: tuple[Cont[int], Cont[int], int], caller_cont_k: Cont[int], fn: Callable[[Callable[[int], int], tuple[tuple[int, int]]], int], v_in: int, params: tuple[tuple[int, int]]) -> int:
    state[1] = caller_cont_k
    # print(300)
    if state[2] == 1:
        g = state[0]
        # print(100)
        g(v_in)
    elif state[2] == 0:
        state[2] = 1
        f: Callable[[int], int] = lambda v_out: gen_step_trampoline(v_out, state) 
        res = fn(f, params)
        state[2] = 2
        k = state[1]
        k(res)
    return -1    

def gen_step_trampoline(v_out: int, state: tuple[Cont[int], Cont[int], int]) -> int:
    m: Callable[[Cont[int]], int] = lambda gen_cont_k: gen_step(state, gen_cont_k, v_out)
    v = callcc(m)
    return v

def gen_step(state: tuple[Cont[int], Cont[int], int], gen_cont_k: Cont[int], v_out: int) -> int:
    state[0] = gen_cont_k
    k = state[1]
    k(v_out)
    return 0

def make_gen(fn: Callable[[Callable[[int], int], tuple[tuple[int, int]]], int], params: tuple[tuple[int, int]]) -> Callable[[int], int]:
    gen_cont = callcc(id_cont)
    caller_cont = callcc(id_cont)
    gen_state = 0
    state: tuple[Cont[int], Cont[int], int] = (gen_cont, caller_cont, gen_state)
    # f: Callable[[Cont[int]], int] = lambda caller_cont_k: step(state, caller_cont_k, fn)
    # gen: Callable[[int], int] = lambda: callcc(f)
    # params_st = (params[0], params[1])
    gen: Callable[[int], int] = lambda v_in: make_gen_trampoline(fn, state, v_in, params)
    return gen 

def make_gen_trampoline(fn: Callable[[Callable[[int], int], tuple[tuple[int, int]]], int], state: tuple[Cont[int], Cont[int], int], v_in: int, params: tuple[tuple[int, int]]) -> int:
    f: Callable[[Cont[int]], int] = lambda caller_cont_k: step(state, caller_cont_k, fn, v_in, params)
    # print(200)
    # print(params[0][1])
    v = callcc(f)
    return v

def t_yield(y: Callable[[int], int], params: tuple[tuple[int, int]]) -> int:
    i = 0
    if (i > 2):
        y(500 + i)
    else:
        while i < 5:
            r = y(params[0][0])
            params[0][0] = params[0][0] + params[0][1]
            # if i == 3:
            #     return 700
            i = i + 1
        y(500)
    return 30

t = (1, 2)
m = make_gen(t_yield, (t,))
# a = 0
# while a < 20:
#     print(m(-1))
#     a = a + 1
# print(0)
 
print(m(-1))
print(m(-2))
print(m(-3))
print(m(-4))
print(m(-5))
print(m(-6))
print(m(-7))
print(m(-8))
print(t[0])
print(t[1])