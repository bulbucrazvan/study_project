def id(cont: Cont[int]) -> Cont[int]:
    return cont

def lv1(k: int) -> Cont[int]:
    print(k)
    return lv2(k + 1)

def lv2(k: int) -> Cont[int]:
    if k > 5:
        print(k)
        return lv3(k + 6)
    return lv1(k)

def lv3(k: int) -> Cont[int]:
    cont = callcc(id)
    return cont

k = lv1(3)
y = k(3)


# def bgn(x: tuple[int], y: int) -> int:
#     x[0] = x[0] + 5
#     return x[0] + y 



# x = (5,)
# y: Callable[[int], int] = lambda y: bgn(x, y)
# print(y(2))
# x[0] = x[0] + 5
# print(x[0])