# Завдання 2
def update_dict(original: dict, key, value) -> dict:
    return {**original, key: value}


# Завдання 3
def append_tuple(tpl: tuple, item) -> tuple:
    return tpl + (item,)


# Завдання 5
def push(stack: list, item) -> list:
    return [item] + stack


d1 = {'a': 1, 'b': 2}
d2 = update_dict(d1, 'b', 99)
assert d2 == {'a': 1, 'b': 99}
assert d1 == {'a': 1, 'b': 2}

assert append_tuple((1, 2, 3), 4) == (1, 2, 3, 4)
assert append_tuple((), 99) == (99,)

s1 = [3, 2, 1]
s2 = push(s1, 4)
assert s2 == [4, 3, 2, 1]
assert s1 == [3, 2, 1]

print("Усі перевірки пройдено")
