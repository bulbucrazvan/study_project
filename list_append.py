def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

# def f(k: Callable[[list[int]], list[int]]) -> Callable[[list[int]], list[int]]:
#     return k

# # @answer_types(list[int], Callable[[list[int]], list[int]])
# def append(lst: list[int]) -> list[int]:
#     if len(lst) == 0:
#         return shift(f)
#     else:
#         cdr = tail(lst)
#         return [lst[0]] + append(cdr)

# # @answer_types(list[int], Callable[[list[int]], list[int]])
# def reset_handler() -> list[int]:
#     return append([1,2,3])

# def append123() -> Callable[[list[int]], list[int]]:
#     return reset(reset_handler)

# print(append123()([8, 5, 6]))

def append(lst: list[int]) -> list[int]:
    if len(lst) == 0:
        return shift(lambda k: k)
    else:
        cdr = tail(lst)
        return [lst[0]] + append(cdr)

append123 = reset(lambda: append([1,2,3]))

print(append123([8,5,6]))
