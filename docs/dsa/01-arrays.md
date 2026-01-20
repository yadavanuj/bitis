# Arrays and Lists

Arrays are fundamental data structures that store elements in contiguous memory locations. In Python, `lists` are dynamic arrays.

## Time Complexity

*   **Access**: O(1) - Instant access by index.
*   **Search**: O(n) - Linear scan.
*   **Insert/Delete (End)**: O(1) Amortized.
*   **Insert/Delete (Middle)**: O(n) - Requires shifting elements.

## Common Algorithmic Patterns

### 1. Two Pointers

Use two pointers to traverse the array, often from different ends or at different speeds.

**Example: Reverse an Array**

**Problem**: Given an array, reverse the order of its elements.
**Goal**: Do this **in-place** (without creating a new array) to save memory.

```python
def reverse_array(arr):
    left, right = 0, len(arr) - 1
    while left < right:
        arr[left], arr[right] = arr[right], arr[left]
        left += 1
        right -= 1
    return arr

print(reverse_array([1, 2, 3, 4, 5])) # [5, 4, 3, 2, 1]
```

### 2. Sliding Window

Use a "window" (sub-array) that slides over the array to solve problems involving contiguous subarrays.

**Example: Max Sum of Subarray of Size K**

**Problem**: Find the maximum sum of any contiguous subarray of size `k`.
**Naive Approach**: Calculate the sum of every subarray of size k. This is slow (O(n*k)).
**Sliding Window**: We maintain a running sum. When we move to the next position, we subtract the element leaving the window and add the element entering. This is fast (O(n)).

```python
def max_sum_subarray(arr, k):
    max_sum = 0
    window_sum = sum(arr[:k])
    max_sum = window_sum

    for i in range(len(arr) - k):
        # Slide window: Subtract element leaving, add element entering
        window_sum = window_sum - arr[i] + arr[i + k]
        max_sum = max(max_sum, window_sum)
    
    return max_sum

print(max_sum_subarray([2, 1, 5, 1, 3, 2], 3)) # 9 (5+1+3)
```

### 3. Prefix Sum

Precompute cumulative sums to answer range sum queries in O(1).

**Example: Range Sum Query**

**Problem**: Calculate the sum of elements between indices `left` and `right` multiple times.
**Naive Approach**: Loop from `left` to `right` for every query. This is slow if there are many queries (e.g., O(n * q)).

**Prefix Sum Approach**:
Imagine you have `arr = [2, 4, 1, 5]`.
We build a `prefix` array where `prefix[i]` stores the sum of all numbers **before** index `i`.
`prefix = [0, 2, 6, 7, 12]`

*   `prefix[0] = 0` (sum of 0 items)
*   `prefix[1] = 2` (sum of first item)
*   `prefix[2] = 2 + 4 = 6`
*   `prefix[3] = 2 + 4 + 1 = 7`
*   `prefix[4] = 2 + 4 + 1 + 5 = 12`

To find the sum of `arr[1]` to `arr[2]` (i.e. `4, 1`), we do:
`prefix[3] - prefix[1]` = `7 - 2` = `5`.

**Formula**: Sum from `L` to `R` is `prefix[R + 1] - prefix[L]`.
This subtraction takes O(1) time regardless of how big the range is.

```python
class PrefixSum:
    def __init__(self, arr):
        self.prefix = [0] * (len(arr) + 1)
        for i in range(len(arr)):
            self.prefix[i + 1] = self.prefix[i] + arr[i]

    def range_sum(self, left, right):
        # Sum from index left to right (inclusive)
        return self.prefix[right + 1] - self.prefix[left]

arr = [1, 2, 3, 4, 5]
ps = PrefixSum(arr)
print(ps.range_sum(1, 3)) # 2 + 3 + 4 = 9
```
