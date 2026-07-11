def print_list_list(l: list[list[int]]):
    i = 0
    while i < len(l):
        print_list(l[i])
        i = i + 1
    return

def print_list(l: list[int]):
    i = 0
    while i < len(l):
        print(l[i])
        i = i + 1
    return


def flatten(l: list[list[int]]) -> list[int]:
    res_list: list[int] = []
    i = 0
    j = 0
    while i < len(l):
        res_list = res_list + l[i]
        i = i + 1
    return res_list

x = [1, 2, 3]
y = [4, 5]
z = [x + y, [1, 2]]
print_list(flatten(z))

