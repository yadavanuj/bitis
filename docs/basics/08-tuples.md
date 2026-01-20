# Tuples

Tuples are similar to lists, but they are **immutable**. Once created, they cannot be changed.

## Basics

Tuples are created using parentheses `()`.

```python
point = (10, 20)
rgb = (255, 0, 0)
```

**Note**: To create a tuple with a single item, you must include a trailing comma.

```python
single = (1,) # Tuple
not_tuple = (1) # Integer
```

## Why use Tuples?

1.  **Immutability**: Ensures data integrity. If you have data that shouldn't change (like coordinates), use a tuple.
2.  **Performance**: Tuples are slightly faster than lists.
3.  **Dictionary Keys**: Tuples can be used as dictionary keys (because they are immutable and hashable), whereas lists cannot.

## Unpacking

Tuple unpacking allows you to assign values to variables in a single line.

```python
point = (3, 4)
x, y = point
print(x) # 3
print(y) # 4
```

## Methods

Since tuples are immutable, they have very few methods:

*   `count(x)`: Returns the number of times `x` appears.
*   `index(x)`: Returns the index of `x`.
