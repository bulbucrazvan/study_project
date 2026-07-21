def gen_a(m: tuple[int]) -> Generator[tuple[int], tuple[int]]:
    # m = (1,)
    a = 5
    # yield (10,), b = (1,) -- same tuple as m
    b = yield (a + 5,)
    # modify the tuple from both references to check that they're the same
    m[0] = b[0] + 4
    b[0] = m[0] + 500
    print(m[0])
    # final value should be 505 in both m, b, and tup in the main function
    c = yield b
    print(c[0])
    b[0] = 10
    return m

tup = (1,)
# generator gets created, hasn't started yet
a = gen_a(tup)
# start generator, input value gets ignored as first yield hasn't been reached it
# tmp = (10,) -- return value of first yield
tmp = a(tup)
print(tmp[0])
# send tup to generator -- input tuple is the same as the tuple sent at generator creation
# b gets the other reference from gen_a to tup, with value changed
b = a(tup)
print(b[0])
print(tup[0])
tup[0] = 15
print(a(tup)[0])
