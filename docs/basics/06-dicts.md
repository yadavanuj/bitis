# Dictionaries

Dictionaries (or `dict`) are unordered collections of key-value pairs. They are extremely fast for lookups.

## Basics

Dictionaries are created using curly braces `{}` with `key: value` pairs.

```python
student = {
    "name": "Alice",
    "age": 20,
    "grade": "A"
}
```

### Accessing Values

You can access values by checking their key:

```python
print(student["name"]) # "Alice"
```

If a key doesn't exist, accessing it directly raises a `KeyError`. To avoid this, use `.get()`:

```python
print(student.get("height")) # None
print(student.get("height", 170)) # 170 (default value)
```

## Adding and Updating

Dictionaries are mutable. You can add new keys or update existing ones.

```python
student["school"] = "High School" # Add new
student["age"] = 21 # Update existing
```

## Common Methods

*   `keys()`: Returns a view of all keys.
*   `values()`: Returns a view of all values.
*   `items()`: Returns a view of all (key, value) pairs.
*   `pop(key)`: Removes a key and returns its value.

```python
for key, value in student.items():
    print(f"{key}: {value}")
```
