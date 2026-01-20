# Strings

In Python, sequences of characters are immutable. This means modifying a string creates a new one, which can be expensive if done repeatedly.

## Efficiency Tip

**Don't** do this (O(n^2)):
```python
s = ""
for char in ["a", "b", "c"]:
    s += char
```

**Do** this (O(n)):
```python
chars = ["a", "b", "c"]
s = "".join(chars)
```

## Common Algorithmic Patterns

### 1. Anagram Check

**Problem**: Determine if two strings `s` and `t` are anagrams (contain the same characters with the same frequencies).
**Approach**: Count the frequency of each character in both strings. If the counts match, they are anagrams.

```python
from collections import Counter

def is_anagram(s, t):
    if len(s) != len(t):
        return False
    return Counter(s) == Counter(t)

print(is_anagram("listen", "silent")) # True
```

### 2. Palindrome Check

**Problem**: Determine if a string reads the same forwards and backwards.
**Two Pointers Approach**: Compare the first and last characters, then move inwards. If at any point they don't match, it's not a palindrome.

```python
def is_palindrome(s):
    left, right = 0, len(s) - 1
    while left < right:
        if s[left] != s[right]:
            return False
        left += 1
        right -= 1
    return True

print(is_palindrome("racecar")) # True
```

### 3. Longest Substring Without Repeating Characters

**Problem**: Find the length of the longest substring that has no duplicate characters.
**Example**: "abcabcbb" -> "abc" (3).
**Sliding Window Approach**:
1.  Use `left` pointer for the start of the window and `right` for the end.
2.  Use a set to track characters in the current window.
3.  If `s[right]` is already in the set, shrink the window from the `left` until the duplicate is removed.
4.  Update the maximum length.

```python
def length_of_longest_substring(s):
    char_set = set()
    left = 0
    max_len = 0

    for right in range(len(s)):
        while s[right] in char_set:
            char_set.remove(s[left])
            left += 1
        char_set.add(s[right])
        max_len = max(max_len, right - left + 1)
    
    return max_len

print(length_of_longest_substring("abcabcbb")) # 3
```
