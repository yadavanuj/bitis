# Dunder Methods

"Dunder" stands for **D**ouble **Under**score. These are special methods that allow your objects to behave like native Python types.

## `__repr__`

The `__repr__` method should return an unambiguous string representation of the object, primarily for debugging.

```python
class Point:
    def __init__(self, x, y):
        self.x = x
        self.y = y

    def __repr__(self):
        return f"Point(x={self.x}, y={self.y})"

p = Point(1, 2)
print(p) # Point(x=1, y=2)
```

## `__eq__`

This method defines how two objects are compared for equality using `==`.

```python
class Point:
    # ... (init and repr)
    def __eq__(self, other):
        return self.x == other.x and self.y == other.y

p1 = Point(1, 2)
p2 = Point(1, 2)
print(p1 == p2) # True (without __eq__, this would be False)
```

## `__lt__`

Defines the behavior of the less-than operator `<`. This also enables sorting!

```python
class Student:
    def __init__(self, name, score):
        self.name = name
        self.score = score

    def __lt__(self, other):
        return self.score < other.score

s1 = Student("Alice", 85)
s2 = Student("Bob", 90)
print(s1 < s2) # True

students = [s2, s1]
students.sort() # Uses __lt__ automatically
```

## `__hash__`

If you want to use your objects as dictionary keys or in sets, they must be hashable. If you implement `__eq__`, you probably need to implement `__hash__` as well.

**Note**: Mutable objects should generally not be hashable.

```python
class Point:
    # ... (init, eq)
    def __hash__(self):
        return hash((self.x, self.y))

p = Point(1, 2)
s = {p} # Now we can add it to a set
```
