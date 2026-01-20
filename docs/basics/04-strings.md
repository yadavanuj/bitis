# Strings

Strings are used to store text. In Python, sequences of characters are enclosed within single quotes (`'`) or double quotes (`"`).

## Basics

```python
name = "Bit"
greeting = 'Hello'
```

### Indexing and Slicing

Strings are sequences, meaning you can access individual characters using an index (starting from 0).

```python
s = "Python"
print(s[0])  # 'P'
print(s[-1]) # 'n' (last character)
```

You can also extract a substring using slicing `[start:end]`. The `start` is inclusive, and `end` is exclusive.

```python
print(s[0:2]) # 'Py'
print(s[2:])  # 'thon'
print(s[::-1]) # 'nohtyP' (reverse string)
```

## Immutability

Strings in Python are **immutable**. This means you cannot change individual characters in a string once it is created.

```python
s = "hello"
# s[0] = 'H'  # This will raise a TypeError
s = "H" + s[1:] # This creates a NEW string
```

## Formatting (f-strings)

The best way to format strings in Python (version 3.6+) is using f-strings.

```python
name = "Alice"
age = 25
print(f"My name is {name} and I am {age} years old.")
```

## Common Methods

*   `split(sep)`: Splits a string into a list based on a separator.
*   `join(iterable)`: Joins elements of an iterable into a string.
*   `strip()`: Removes leading and trailing whitespace.
*   `replace(old, new)`: Replaces occurrences of a substring.
*   `lower()`, `upper()`: Converts to lowercase or uppercase.
*   `find(sub)`: Returns the lowest index where substring is found (or -1).

```python
s = "  Python is fun  "
print(s.strip().upper()) # "PYTHON IS FUN"
words = s.split() # ['Python', 'is', 'fun']
print("-".join(words)) # "Python-is-fun"
```
