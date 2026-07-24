# shift_handler: Callable[[Callable[[int], bool]], bool] = lambda k: True
# reset_handler: Callable[[], int] = lambda: 1 + shift(shift_handler)
# print(reset(reset_handler))


f: Callable[[int], int] = lambda x: x + 1
tup: tuple[Callable[[int], int]] = (f,)
print(tup[0](True))