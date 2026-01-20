# Hashmaps (Dictionaries)

A Hashmap is a data structure that maps keys to values for highly efficient lookup, insertion, and deletion. In Python, this is the `dict`.

## Hashing Concept

**Hashing** is the process of converting a given key (like a string or number) into a numerical value (hash code). This value determines where the data is stored in memory.

*   **Hash Function**: Converts key -> index.
*   **Collision**: When two different keys generate the same index. Handled by Chaining (linked lists) or Open Addressing.

## Implementing a Simple Hashmap

To understand how it works under the hood, let's build a basic Hashmap using chaining for collision resolution.

```python
class MyHashMap:
    def __init__(self, size=1000):
        self.size = size
        self.buckets = [[] for _ in range(size)]

    def _hash(self, key):
        return hash(key) % self.size

    def put(self, key, value):
        index = self._hash(key)
        for i, (k, v) in enumerate(self.buckets[index]):
            if k == key:
                self.buckets[index][i] = (key, value) # Update
                return
        self.buckets[index].append((key, value)) # Add

    def get(self, key):
        index = self._hash(key)
        for k, v in self.buckets[index]:
            if k == key:
                return v
        return -1 # Not found

    def remove(self, key):
        index = self._hash(key)
        for i, (k, v) in enumerate(self.buckets[index]):
            if k == key:
                del self.buckets[index][i]
                return
```

## Algorithmic Patterns

### 1. Two Sum

**Problem**: Find indices of two numbers that add up to a `target`.
**Hashmap Approach**: We iterate through the array. For each number `num`, we calculate `complement = target - num`. If `complement` is already in our hashmap, we found the pair. If not, we store `num` and its index.

```python
def two_sum(nums, target):
    seen = {} # val -> index
    for i, num in enumerate(nums):
        complement = target - num
        if complement in seen:
            return [seen[complement], i]
        seen[num] = i
    return []

print(two_sum([2, 7, 11, 15], 9)) # [0, 1]
```

### 2. Group Anagrams

**Problem**: Group strings that are anagrams of each other.
**Hashmap Approach**: Anagrams have the same "signature" when sorted. We use the sorted string (tuple) as the key and a list of original strings as the value.

```python
from collections import defaultdict

def group_anagrams(strs):
    groups = defaultdict(list)
    for s in strs:
        # Sort string to use as key. Tuples are hashable.
        key = tuple(sorted(s))
        groups[key].append(s)
    return list(groups.values())

print(group_anagrams(["eat", "tea", "tan", "ate", "nat", "bat"]))
# [['eat', 'tea', 'ate'], ['tan', 'nat'], ['bat']]
```

### 3. First Unique Character

**Problem**: Find the first character in a string that does not repeat.
**Hashmap Approach**: Store the frequency of each character. Then, iterate through the string again and check the count.

```python
from collections import Counter

def first_uniq_char(s):
    count = Counter(s) # O(n)
    
    for i, char in enumerate(s):
        if count[char] == 1:
            return i
    return -1

print(first_uniq_char("leetcode")) # 0 (l)
print(first_uniq_char("loveleetcode")) # 2 (v)
```

### 4. Longest Consecutive Sequence

**Problem**: Given an unsorted array, find the length of the longest consecutive elements sequence.
**Hashmap (Set) Approach**: Use a set for O(1) lookups. For each number `num`, if `num - 1` is not in the set, it means `num` is the start of a sequence. We then check for `num + 1`, `num + 2`, etc.

```python
def longest_consecutive(nums):
    num_set = set(nums)
    longest = 0

    for num in num_set:
        # Only check start of sequences
        if num - 1 not in num_set:
            current_num = num
            current_streak = 1

            while current_num + 1 in num_set:
                current_num += 1
                current_streak += 1
            
            longest = max(longest, current_streak)

    return longest

print(longest_consecutive([100, 4, 200, 1, 3, 2])) # 4 -> [1, 2, 3, 4]
```

