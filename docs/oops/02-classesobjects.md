# Classes and Objects

In Python, almost everything is an object. A class is the blueprint for creating objects.

## Classes vs Objects

*   **Class**: The blueprint or template. It defines the structure and behavior.
*   **Object**: An instance of the class. It is a concrete realization of the blueprint.

```python
# The Class (Blueprint)
class Car:
    pass

# The Objects (Instances)
my_car = Car()
your_car = Car()
```

## The `__init__` Method

The `__init__` method is a special method (constructor) that is called automatically when an object is created. It is used to initialize the object's state (attributes).

```python
class Person:
    def __init__(self, name, age):
        self.name = name  # Instance variable
        self.age = age    # Instance variable

p1 = Person("Alice", 30)
print(p1.name) # Alice
```

**Note**: `self` is a reference to the current instance of the class. It is used to access variables that belong to the class.

## Instance vs Class Variables

*   **Instance Variables**: Unique to each instance. Defined inside methods using `self`.
*   **Class Variables**: Shared by all instances. Defined directly inside the class.

```python
class Dog:
    species = "Canis familiaris"  # Class Variable (Shared)

    def __init__(self, name):
        self.name = name          # Instance Variable (Unique)

d1 = Dog("Buddy")
d2 = Dog("Max")

print(d1.species) # Canis familiaris
print(d2.species) # Canis familiaris
print(d1.name)    # Buddy
print(d2.name)    # Max
```

## Methods

Methods are functions defined inside a class that describe the behaviors of an object. The first parameter is always `self`.

```python
class Circle:
    def __init__(self, radius):
        self.radius = radius

    def area(self):
        return 3.14 * (self.radius ** 2)

c = Circle(5)
print(c.area()) # 78.5
```
