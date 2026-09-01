# shift_handler: Callable[[Callable[[int], bool]], bool] = lambda k: True
# reset_handler: Callable[[], int] = lambda: 1 + shift(shift_handler)
# print(reset(reset_handler))


f = lambda x: x + 1
tup = (f,)
print(tup[0](1))