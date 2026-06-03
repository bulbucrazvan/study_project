def escape(f: Callable[[Callable[[int], int]], int]) -> int:
    g: Callable[[Cont[int]], int] = lambda k: f(lambda x: k(x))
    r = callcc(g)
    return r


def reset(t: Callable[[], int], state: tuple[Callable[[int], int], Cont[int]]) -> int:
    f: Callable[[Cont[int]], int] = lambda k: helper1(k, state, t)
    v = callcc(f)
    return v

def helper1(k: Cont[int], state: tuple[Callable[[int], int], Cont[int]], t: Callable[[], int]) -> int:
    m = state[1]
    f: Callable[[int], int] = lambda r: helper2(k, state, r, m)
    state[0] = f
    res = t()
    state[1](res)
    return 0

def helper2(k: Cont[int], state: tuple[Callable[[int], int], Cont[int]], r: int, m: Cont[int]) -> int:
    state[1] = m
    k(r)
    return 0

def shift(h: Callable[[Callable[[int], int]], int], state: tuple[Callable[[int], int], Cont[int]]) -> int: 
    f: Callable[[Cont[int]], int] = lambda k: helper3(k, h, state)
    p = callcc(f)
    return p

def helper3(k: Cont[int], h: Callable[[Callable[[int], int]], int], state: tuple[Callable[[int], int], Cont[int]]) -> int:
    g: Callable[[int], int] = lambda v: reset(lambda : k(v), state)
    state[1](h(g))
    return 0


def test(state: tuple[Callable[[int], int], Cont[int]]) -> int:
    res = 2
    my_h: Callable[[Callable[[int], int]], int] = lambda k: k(k(10))
    res2 = shift(my_h, state)
    return res + res2

def id_cont(cont: Cont[int]) -> Cont[int]:
    return cont


st0: Callable[[int], int] = lambda v: 5 + 1
st1 = callcc(id_cont)
state = (st0, st1)

# my_h: Callable[Callable[[int], int], int] = lambda k: k(k(10))
f: Callable[[], int] = lambda: test(state)

x = 1 + reset(f, state)