# Composition

Composition is a design principle where a class is composed of one or more objects of other classes. It represents a **"has-a"** relationship.

## Composition vs Inheritance

*   **Inheritance**: "Is-a" relationship (Dog is an Animal). Reuses code by extending a class.
*   **Composition**: "Has-a" relationship (Car has an Engine). Reuses code by containing an instance of a class.

**Why favor Composition?**
1.  **Flexibility**: You can change the composed object at runtime.
2.  **Loose Coupling**: Changes in the component class don't inherently break the composite class.

## Example

Let's look at the `Car` and `Engine` example again.

```python
class Engine:
    def __init__(self, type):
        self.type = type

    def start(self):
        print(f"{self.type} Engine started")

class Car:
    def __init__(self, model, engine_type):
        self.model = model
        self.engine = Engine(engine_type) # Has-a Engine

    def drive(self):
        self.engine.start()
        print(f"{self.model} is moving")

my_car = Car("Tesla", "Electric")
my_car.drive()
# Electric Engine started
# Tesla is moving
```

In this example, `Car` is not an `Engine`, but it *uses* an `Engine` to function. This is composition.
