# Inheritance

Inheritance is a mechanism where a new class (child/derived class) derives properties and behavior from an existing class (parent/base class). It represents an **"is-a"** relationship.

## Basic Syntax

```python
class Animal:
    def __init__(self, name):
        self.name = name

    def speak(self):
        print("Some sound")

class Dog(Animal):  # Dog "is-a" Animal
    def speak(self):
        print("Woof!")

d = Dog("Buddy")
print(d.name) # Inherited from Animal
d.speak()     # Woof! (Overridden)
```

## When to Use

1.  **Code Reuse**: If multiple classes share common logic (e.g., `Dog`, `Cat`, `Bird` all share logic from `Animal`).
2.  **Logical Hierarchy**: When there is a clear hierarchical relationship.

## When NOT to Use

Do not use inheritance just to share code if there isn't an "is-a" relationship.

**Bad Example**:
Creating a `Car` class that inherits from `Engine` just to use `start_engine()`. A Car **has-an** Engine, it **is-not-an** Engine.

**Better Approach (Composition)**:
The `Car` class should have an instance of `Engine` inside it.

```python
# Composition > Inheritance (often)
class Engine:
    def start(self):
        pass

class Car:
    def __init__(self):
        self.engine = Engine()  # Has-a relationship
```
