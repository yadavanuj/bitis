# Functions

Functions help organize code into reusable blocks. In DSA, you'll often write helper functions (e.g., `dfs`, `bfs`, `check`).

## Defining Functions

```python
def add(a: int, b: int) -> int:
    return a + b
```

**Note:** The return type hint `-> int` is optional but recommended.

## Arguments

### Positional vs Keyword Arguments

```python
def greet(name, msg="Hello"):
    print(f"{msg}, {name}")

greet("Alice")          # Hello, Alice
greet("Bob", msg="Hi")  # Hi, Bob
```

### *args and **kwargs

Useful when you don't know the number of arguments (e.g., writing a decorator or wrapper).

```python
def print_all(*args):
    for arg in args:
        print(arg)

print_all(1, 2, 3)
```

## Return Values

Python functions always return something. If no `return` statement is executed, they return `None`.

functions can return multiple values (as a tuple).

```python
def get_min_max(nums):
    return min(nums), max(nums)

low, high = get_min_max([1, 5, 2])
```

## Internal Functions (Nested Functions)

In Python, you can define functions inside other functions. This is **extremely common** in DSA for recursion (DFS/BFS) to avoid passing global state variables around.

```python
def solve(root):
    result = []
    
    def dfs(node):
        if not node:
            return
        result.append(node.val)
        dfs(node.left)
        dfs(node.right)
    
    dfs(root)
    return result
```

Key benefit: `dfs` has access to `result` from the outer scope (Closure).

### `nonlocal` keyword

If you need to *modify* an immutable variable from the outer scope (like an integer counter), you must use `nonlocal`.

```python
def count_nodes(root):
    count = 0
    
    def dfs(node):
        nonlocal count  # Required to modify 'count'
        if not node:
            return
        count += 1
        dfs(node.left)
        dfs(node.right)
            
    dfs(root)
    return count
```

Without `nonlocal`, `count += 1` would try to create a new local variable `count` and fail because it's referenced before assignment.

## Lambda Functions

Anonymous one-line functions. Useful for sorting.

```python
pairs = [(1, 2), (3, 1), (5, 0)]

# Sort by the second element
pairs.sort(key=lambda x: x[1])
# [(5, 0), (3, 1), (1, 2)]
```

## Built-in Functions for DSA

- `len(x)`: Length.
- `min(x)`, `max(x)`: Min/Max.
- `sum(x)`: Sum of elements.
- `sorted(x)`: Returns a new sorted list.
- `abs(x)`: Absolute value.
- `map(func, iter)`: Apply func to all items.
- `filter(func, iter)`: Filter items.

```python
nums = "1 2 3 4"
arr = list(map(int, nums.split()))
```