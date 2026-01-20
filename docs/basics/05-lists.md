# Lists

Lists are ordered, mutable sequences of items. They are one of the most used data structures in Python.

## Basics

Lists are created using square brackets `[]`.

```python
numbers = [1, 2, 3, 4, 5]
mixed = [1, "two", 3.0, True]
```

### Indexing and Slicing

Just like strings, lists support 0-based indexing and slicing.

```python
nums = [10, 20, 30, 40]
print(nums[0])    # 10
print(nums[-1])   # 40
print(nums[:2])   # [10, 20]
```

## Mutability

Unlike strings, lists are **mutable**. You can change their content in place.

```python
nums = [1, 2, 3]
nums[0] = 100
print(nums) # [100, 2, 3]
```

## Common Methods

*   `append(x)`: Adds `x` to the end of the list.
*   `pop(i)`: Removes and returns the item at index `i` (default last).
*   `insert(i, x)`: Inserts `x` at index `i`.
*   `remove(x)`: Removes the first occurrence of `x`.
*   `sort()`: Sorts the list in place.
*   `reverse()`: Reverses the list in place.

```python
stack = []
stack.append(1)
stack.append(2)
print(stack.pop()) # 2
```

## List Comprehensions

List comprehensions provide a concise way to create lists.

```python
squares = [x**2 for x in range(5)]
# [0, 1, 4, 9, 16]

evens = [x for x in range(10) if x % 2 == 0]
# [0, 2, 4, 6, 8]
```
