# Modules and Packages

As your program grows, you need to organize your code into multiple files. In Python, a file containing Python code is called a **module**.

## Creating a Module

Any Python file (ending in `.py`) is a module.

**File: `math_utils.py`**
```python
def add(a, b):
    return a + b

def subtract(a, b):
    return a - b

PI = 3.14159
```

## Importing Modules

You can use the code from a module in another file using the `import` statement.

**File: `main.py`**

### 1. Simple Import
```python
import math_utils

print(math_utils.add(5, 3)) # 8
print(math_utils.PI)        # 3.14159
```

### 2. Import Specific Items
```python
from math_utils import add, PI

print(add(10, 5)) # 15
print(PI)         # 3.14159
```

### 3. Import with Alias
```python
import math_utils as mu

print(mu.subtract(10, 2)) # 8
```

## Packages

A **package** is a directory containing multiple module files. It must (usually) contain a file named `__init__.py`. This file can be empty, or it can execute initialization code for the package.

**Directory Structure:**
```
my_package/
    __init__.py
    module1.py
    module2.py
```

**Usage:**
```python
from my_package import module1
```

## The `if __name__ == "__main__":` Block

Sometimes you want to write code that runs only when the file is executed directly as a script, but *not* when it is imported as a module.

```python
# calculator.py

def square(x):
    return x * x

if __name__ == "__main__":
    # This block only runs if you run 'python calculator.py'
    # It does NOT run if you do 'import calculator'
    print("Testing square function:")
    print(square(5))
```
