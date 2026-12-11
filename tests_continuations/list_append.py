def tail(lst: list[int]) -> list[int]:
    res: list[int] = []
    i = 1
    while i < len(lst):
        res = res + [lst[i]]
        i = i + 1
    return res

def append(lst: list[int]) -> list[int]:
    if len(lst) == 0:
        return shift(lambda k: k)
    else:
        cdr = tail(lst)
        return [lst[0]] + append(cdr)

append123 = reset(lambda: append([1,2,3]))

print(append123([8,5,6]))
