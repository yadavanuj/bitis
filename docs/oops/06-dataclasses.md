# Data Classes

Available from Python 3.7+, Data Classes provide a way to automate the creation of classes that are primarily used to store data.

## The Problem

Before data classes, creating a simple container for data required writing a lot of boilerplate code:

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point(x={self.x}, y={self.y})"

    def __eq__(self, other):
        return self.x == other.x and self.y == other.y
```

## The Solution: `@dataclass`

With data classes, the compiler generates `__init__`, `__repr__`, `__eq__`, and more for you.

```python
from dataclasses import dataclass

@dataclass
class Point:
    x: int
    y: int

p1 = Point(1, 2)
p2 = Point(1, 2)

print(p1)       # Point(x=1, y=2)
print(p1 == p2) # True
```

## Configuration

You can customize the behavior of the data class:

*   `frozen=True`: Makes the object immutable (read-only).
*   `order=True`: Generates `__lt__`, `__le__`, `__gt__`, `__ge__` methods for sorting.

```python
@dataclass(frozen=True, order=True)
class Score:
    value: int
    player: str

s1 = Score(90, "Alice")
# s1.value = 100  # Raises FrozenInstanceError
```
