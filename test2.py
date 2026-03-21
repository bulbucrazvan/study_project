def f(k: Callable[[int], int]) -> int:
    return 2 + k(5)

x = 5 + f(lambda p: p + 2)
print(x)