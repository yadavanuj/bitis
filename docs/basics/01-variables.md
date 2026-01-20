# Variables and Types

In Python, understanding variables and types is crucial for solving DSA problems efficiently. Python handles variables differently than languages like C++ or Java.

## Variables are References

In Python, variables are not "boxes" that store data. They are **labels** or **references** pointing to objects in memory.

```python
x = 10
y = x
x = 20

print(y)  # Output: 10
```

When you do `y = x`, `y` points to the same object `10`. When you do `x = 20`, `x` is moved to point to a new object `20`, but `y` still points to `10`.

## Basic Data Types

For DSA, you primarily deal with these primitive types:

### Integers (`int`)
Python integers have **arbitrary precision**. This means they can be as large as your memory allows. You don't need to worry about integer overflow (like `2^31 - 1` in C++).

```python
x = 2**100
print(x)  # This works perfectly fine
```

### Floats (`float`)
Floats are implemented using double precision (64-bit). Be careful with precision comparisons.

```python
0.1 + 0.2 == 0.3  # False!
```

**Tip:** For competitive programming, avoid floats if possible, or use epsilon for comparisons (`abs(a - b) < 1e-9`).

### Booleans (`bool`)
Values: `True` and `False`.
In Python, `True` acts like `1` and `False` acts like `0` in numeric contexts.

```python
print(True + True)  # Output: 2
```

### Strings (`str`)
Strings are **immutable**. You cannot change a character in place.

```python
s = "hello"
# s[0] = "H"  # TypeError: 'str' object does not support item assignment
s = "H" + s[1:]  # This creates a new string
```

## Dynamic Typing vs Type Hinting

Python is dynamically typed:

```python
x = 10
x = "hello"  # Valid, but not recommended in the same scope
```

However, for DSA interviews and clarity, use **Type Hints**:

```python
count: int = 0
name: str = "Alice"
is_valid: bool = True
```

Type hints don't enforce types at runtime but help you and your interviewer understand the expected data structure.

## Multiple Assignment (Unpacking)

A powerful feature in Python, often used for swapping values without a temp variable:

```python
x, y = 10, 20
x, y = y, x  # Swap
```

## Variable Scope

Python has no block scope (except for functions, classes, and modules). Variables defined inside an `if` block or `for` loop leak out.

```python
if True:
    x = 100
print(x)  # Output: 100 (Accessible!)
```