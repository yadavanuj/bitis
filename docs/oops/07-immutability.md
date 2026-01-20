# Immutability

An object is **immutable** if its state cannot be modified after it is created.

## Why use Immutability?

1.  **Predictability**: You know the data won't change unexpectedly, which simplifies debugging.
2.  **Thread Safety**: Immutable objects are inherently safe to share across threads (no race conditions).
3.  **Hashability**: Only immutable objects can be used as dictionary keys or stored in sets.

## Achieving Immutability in Python

### 1. Built-in Types

Use `tuple` instead of `list`, and `frozenset` instead of `set`.

```python
coordinates = (10, 20)
# coordinates[0] = 15 # TypeError
```

### 2. Frozen Data Classes

As seen in the previous chapter, you can use `@dataclass(frozen=True)`.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Config:
    host: str
    port: int

c = Config("localhost", 8080)
```

### 3. Properties

You can use the `@property` decorator to create read-only attributes.

```python
class Circle:
    def __init__(self, radius):
        self._radius = radius

    @property
    def radius(self):
        return self._radius

c = Circle(5)
print(c.radius) # 5
# c.radius = 10 # AttributeError: can't set attribute
```
