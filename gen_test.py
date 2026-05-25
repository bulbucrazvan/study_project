def id_cont(cont: Cont[int]) -> Cont[int]:
    return cont

def step(state: tuple[Cont[int], Cont[int], int], caller_cont_k: Cont[int], n: int) -> int:
    state[1] = caller_cont_k
    if state[2] == 1:
        g = state[0]
        # print(15)
        g(110)
    elif state[2] == 0:
        state[2] = 1
        i = 0
        # while i < n:
        while True:
            m: Callable[[Cont[int]], int] = lambda gen_cont_k: gen_step(state, gen_cont_k, i)
            callcc(m)
            i = i + 1
            # print(i)
        state[2] = 2
        k = state[1]
        k(-1)
    # k = state[1]
    # k(-1)   
    return -1    
    
def gen_step(state: tuple[Cont[int], Cont[int], int], gen_cont_k: Cont[int], v: int) -> int:
    state[0] = gen_cont_k
    k = state[1]
    # print(v)
    k(v)
    return 0

def make_gen(n: int) -> Callable[[], int]:
    gen_cont = callcc(id_cont)
    caller_cont = callcc(id_cont)
    gen_state = 0
    state: tuple[Cont[int], Cont[int], int] = (gen_cont, caller_cont, gen_state)
    f: Callable[[Cont[int]], int] = lambda caller_cont_k: step(state, caller_cont_k, n)

    gen: Callable[[], int] = lambda: callcc(f)
    return gen 

m = make_gen(10)
i = 0
# while i < 9:
#     print(m())
#     # print(n())
#     i = i + 1
print(m())
print(m())
print(m())
print(m())
print(m())
# n = make_gen(40)
# i = 0
# while i < 10:
#     print(n())
#     i = i + 1

# print(n() + m())
# print(m())
# print(m())