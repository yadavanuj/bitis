# Sets

Sets are strictly unordered collections of **unique** elements. They are heavily used for removing duplicates and mathematical operations.

## Basics

Sets are created using curly braces `{}` or the `set()` constructor. Note that `{}` creates an empty dictionary, so use `set()` for an empty set.

```python
numbers = {1, 2, 3, 3, 4}
print(numbers) # {1, 2, 3, 4} (Duplicates removed)
empty_set = set()
```

## Operations

*   `add(x)`: Adds element `x` to the set.
*   `remove(x)`: Removes `x` (raises error if not found).
*   `discard(x)`: Removes `x` (no error if not found).

```python
s = {1, 2}
s.add(3)
```

## Mathematical Operations

Sets support mathematical operations like union, intersection, and difference.

```python
a = {1, 2, 3}
b = {3, 4, 5}

print(a | b) # Union: {1, 2, 3, 4, 5} -> All elements
print(a & b) # Intersection: {3}     -> Common elements
print(a - b) # Difference: {1, 2}    -> Elements in a but not b
```
