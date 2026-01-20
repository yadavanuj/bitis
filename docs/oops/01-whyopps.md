# Why OOP?

Object-Oriented Programming (OOP) is a paradigm that structures programs so that properties and behaviors are bundled into individual objects.

## Real-world Modeling

OOP allows us to model software objects after real-world objects. For example, if we are building a banking system, we can create a `BankAccount` object.

*   A `BankAccount` has **attributes** like `balance`, `owner_name`, `account_number`.
*   A `BankAccount` has **behaviors** like `deposit`, `withdraw`, `check_balance`.

This makes the code easier to understand because it maps directly to the problem domain.

## State + Behavior

In procedural programming (like writing a script with just functions), data (state) and functions (behavior) are often separate. You might pass a list of numbers to a function to sort it.

In OOP, we combine them. An object holds its own data and knows how to manipulate it.

> "Objects are data with behavior."

## Encapsulation

Encapsulation is the practice of hiding the internal details of how an object works and exposing only what is necessary.

Think of a car. You know how to drive it (interface: steering wheel, pedals), but you don't need to know exactly how the engine combustion works (implementation details).

In Python, this helps prevent accidental modification of data and keeps the code organized.

```python
class Dog:
    def __init__(self, name):
        self.name = name  # State

    def bark(self):       # Behavior
        return f"{self.name} says Woof!"
```
