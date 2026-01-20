# Control Flow

Mastering control flow is essential for implementing algorithms. Python's control flow is clean and readable.

## Conditional Statements

Python uses indentation to define blocks.

```python
x = 10

if x > 0:
    print("Positive")
elif x < 0:
    print("Negative")
else:
    print("Zero")
```

### Truthiness

In Python, the following values are considered `False` in boolean contexts:
- `None`
- `False`
- `0`, `0.0`
- Empty sequences: `""`, `[]`, `()`, `{}`

Everything else is `True`.

```python
stack = []
if not stack:
    print("Stack is empty")
```

## Loops

### While Loop

Standard while loop:

```python
count = 0
while count < 3:
    print(count)
    count += 1
```

### For Loop

Python's `for` loop is a "for-each" loop. It iterates over items in a sequence.

```python
nums = [1, 2, 3]
for x in nums:
    print(x)
```

To iterate a specific number of times, use `range()`.

```python
# 0 to 4
for i in range(5):
    print(i)
```

## Useful Iteration Patterns for DSA

In algorithmic problems, you often need more control than a simple for-each loop.

### Iterating with Index and Value (`enumerate`)

Don't do `range(len(nums))` if you need both index and value.

```python
names = ["Alice", "Bob", "Charlie"]

for i, name in enumerate(names):
    print(f"Index: {i}, Name: {name}")
```

### Zip (Iterating Multiple Lists)

```python
names = ["Alice", "Bob"]
scores = [90, 85, 95]

# zip stops at the shortest list
for name, score in zip(names, scores):
    print(f"{name}: {score}")
# Output:
# Alice: 90
# Bob: 85
# (95 is ignored)
```

### Reversed Iteration

```python
# Using reversed()
for i in reversed(range(5)):
    print(i) # 4, 3, 2, 1, 0

# Using negative step: range(start, stop, step)
# start=4 (inclusive), stop=-1 (exclusive), step=-1
for i in range(4, -1, -1):
    print(i) # 4, 3, 2, 1, 0
```

## Loop Control

- `break`: Exits the nearest enclosing loop immediately.
- `continue`: Skips the rest of the current iteration and jumps to the top of the loop.

```python
# continue example
for i in range(10):
    if i % 2 == 0:
        continue # Skip even numbers
    print(i)

# break example
target = 5
for i in range(10):
    if i == target:
        print("Found it!")
        break
```

## List Comprehensions

A concise way to create lists. Very popular in Python and useful for initializing DP tables or processing arrays.

**Syntax:** `[expression for item in iterable if condition]`

```python
squares = [x**2 for x in range(5)]
# [0, 1, 4, 9, 16]

evens = [x for x in range(10) if x % 2 == 0]
# [0, 2, 4, 6, 8]
```

### 2D Arrays (Matrices)

Be careful when creating 2D arrays!

**Correct way:**
```python
rows, cols = 3, 3
matrix = [[0] * cols for _ in range(rows)]
```

**Incorrect way (Shallow Copy Bug):**
```python
matrix = [[0] * 3] * 3 
# This creates 3 references to the SAME list object.
# [ [ref1], [ref1], [ref1] ]
matrix[0][0] = 99
print(matrix)
# Output: [[99, 0, 0], [99, 0, 0], [99, 0, 0]]
# All rows changed!
```