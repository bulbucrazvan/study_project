def make_gen(k: int) -> tuple[int, int, Callable[[], int]]:
    next: Callable[[], int] = lambda: 0
    state: tuple[int, int, Callable[[], int]] = (0, k, next)
    next: Callable[[], int] = lambda: step(state)
    state[2] = next

    return state


def step(state: tuple[int, int, Callable[[], int]]) -> int:
    h: Callable[[Cont[int]], int] = lambda cont: step_helper(state, cont)
    return callcc(h)

def step_helper(state: tuple[int, int, Callable[[], int]], cont: Cont[int]) -> int:
    f: Callable[[], int] = lambda: cont(0)
    state[2] = f
    if (state[0] < state[1]):
        v = state[0]
        state[0] = state[0] + 1
        return v
    else:
        v = -1
        return v

n = 10
m = make_gen(n)
g = m[2]
print(g())
g = m[2]
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())
print(g())