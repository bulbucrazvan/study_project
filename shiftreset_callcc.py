def abort2(thunk: Callable[[], int], st: tuple[Callable[[int], int]]) -> int:
    v = thunk()
    r = st[0](v)
    return r

def reset2(thunk: Callable[[], int], st: tuple[Callable[[int], int]]) -> int:
    mc = st[0]
    f: Callable[[Cont[int]], int] = lambda k: reset_helper1(k, mc, st, thunk)
    res = callcc(f)
    return res

def reset_helper1(k: Cont[int], mc: Callable[[int], int], st: tuple[Callable[[int], int]], thunk: Callable[[], int]) -> int:
    f: Callable[[int], int] = lambda v: reset_helper2(k, mc, st, v)
    st[0] = f
    abort2(thunk, st)
    return 0

def reset_helper2(k: Cont[int], mc: Callable[[int], int], st: tuple[Callable[[int], int]], v: int) -> int:
    st[0] = mc
    r = k(v)
    return r

def shift2(f: Callable[[Callable[[int], int]] ,int], st: tuple[Callable[[int], int]]) -> int:
    fk: Callable[[Cont[int]], int] = lambda k: shift_helper1(f, st, k)
    r = callcc(fk)
    return r

def shift_helper1(f: Callable[[Callable[[int], int]] ,int], st:tuple[Callable[[int], int]], k: Cont[int]) -> int:
    thnk: Callable[[], int] = lambda: shift_helper2(f, st, k)
    abort2(thnk, st)
    return 0

def shift_helper2(f: Callable[[Callable[[int], int]] ,int], st:tuple[Callable[[int], int]], k: Cont[int]) -> int:
    fn: Callable[[int], int] = lambda v: shift_helper3(st, k, v)
    r = f(fn)
    return r

def shift_helper3(st:tuple[Callable[[int], int]], k: Cont[int], v: int) -> int:
    fn: Callable[[], int] = lambda: k(v)
    r = reset2(fn, st)
    return r

def test(st: tuple[Callable[[int], int]]) -> int:
    res = 2
    my_h: Callable[[Callable[[int], int]], int] = lambda k: k(10) + k(20) + k(k(5))
    res2 = shift2(my_h, st)
    return res + res2
    
init: Callable[[int], int] = lambda v: 0
state: tuple[Callable[[int], int]] = (init,)
f: Callable[[], int] = lambda: test(state)
y = reset2(f, state)
print(y)