# Stacks

A **Stack** is a linear data structure that follows the **LIFO** (Last In, First Out) principle. Think of a stack of plates: you put one on top, and you take the top one off.

## Operations

*   **Push**: Add an element to the top.
*   **Pop**: Remove and return the top element.
*   **Peek/Top**: View the top element without removing it.
*   **IsEmpty**: Check if the stack is empty.

## Python Implementation

In Python, a simple `list` serves as an excellent stack.

```python
stack = []

# Push
stack.append(10)
stack.append(20)
stack.append(30)

# Peek
print(stack[-1]) # 30

# Pop
print(stack.pop()) # 30
print(stack.pop()) # 20
```

### Custom Stack Class

While lists work great, sometimes you might want to wrap it in a class to enforce stack operations only.

```python
class Stack:
    def __init__(self):
        self._items = []

    def push(self, item):
        self._items.append(item)

    def pop(self):
        if not self.is_empty():
            return self._items.pop()
        raise IndexError("Pop from empty stack")

    def peek(self):
        if not self.is_empty():
            return self._items[-1]
        raise IndexError("Peek from empty stack")

    def is_empty(self):
        return len(self._items) == 0

    def size(self):
        return len(self._items)

    def __str__(self):
        return str(self._items)
```

## Algorithmic Patterns

### 1. Valid Parentheses (Matching)

**Problem**: Given a string containing only characters `()[]{}`. determine if the input string is valid. Open brackets must be closed by the same type of brackets in the correct order.
**Approach**: Use a stack to keep track of open brackets. When we see a closing bracket, we check if it matches the most recent open bracket (top of stack).

```python
def is_valid(s):
    stack = []
    mapping = {")": "(", "}": "{", "]": "["}

    for char in s:
        if char in mapping:
            # It's a closing bracket
            top_element = stack.pop() if stack else '#'
            if mapping[char] != top_element:
                return False
        else:
            # It's an opening bracket
            stack.append(char)

    return not stack # True if stack is empty

print(is_valid("()[]{}")) # True
print(is_valid("([)]"))   # False
```

### 2. Monotonic Stack (Next Greater Element)

**Problem**: For each element in an array, find the next greater element to its right. If none exists, output -1.
**Example**: `[4, 5, 2, 25]` -> `[5, 25, 25, -1]`
**Approach**: We maintain a stack of indices such that elements corresponding to these indices are in decreasing order (monotonic decreasing). When we find a number *greater* than what's at the top of the stack, it means we found the "next greater element" for the stack top.

```python
def next_greater_element(nums):
    res = [-1] * len(nums)
    stack = [] # Stores indices

    for i, num in enumerate(nums):
        while stack and nums[stack[-1]] < num:
            index = stack.pop()
            res[index] = num
        stack.append(i)
    
    return res

print(next_greater_element([4, 5, 2, 25]))
# [5, 25, 25, -1]
# [5, 25, 25, -1]
```

### 3. Min Stack

**Problem**: Design a stack that supports push, pop, top, and retrieving the minimum element in constant time O(1).
**Approach**: Use an auxiliary stack (or store pairs) to keep track of the minimum value at each state. When we push a new value, we also push the `min(new_value, current_min)` onto the min-stack.

```python
class MinStack:
    def __init__(self):
        self.stack = []
        self.min_stack = []

    def push(self, val):
        self.stack.append(val)
        # Push to min_stack if it's new minimum or empty
        val = min(val, self.min_stack[-1] if self.min_stack else val)
        self.min_stack.append(val)

    def pop(self):
        self.stack.pop()
        self.min_stack.pop()

    def top(self):
        return self.stack[-1]

    def get_min(self):
        return self.min_stack[-1]
```

### 4. Evaluate Reverse Polish Notation (RPN)

**Problem**: Evaluate a postfix arithmetic expression like `["2", "1", "+", "3", "*"]` -> `(2 + 1) * 3` -> `9`.
**Approach**: Iterate through tokens. If it's a number, push it. If it's an operator, pop two numbers, perform the operation, and push the result back.

```python
def eval_rpn(tokens):
    stack = []
    
    for t in tokens:
        if t not in "+-*/":
            stack.append(int(t))
        else:
            b, a = stack.pop(), stack.pop()
            if t == "+": stack.append(a + b)
            elif t == "-": stack.append(a - b)
            elif t == "*": stack.append(a * b)
            elif t == "/": stack.append(int(a / b)) # Truncate toward zero
            
    return stack[0]

print(eval_rpn(["2", "1", "+", "3", "*"])) # 9
print(eval_rpn(["4", "13", "5", "/", "+"])) # 4 + (13/5) = 4 + 2 = 6
```
