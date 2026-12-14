# longest repeating character replacement in neetcode: find the longest substring with repeating character of k (that can be replaced) return its length
# Time complexity: O(m*n)
class Solution:
    def characterReplacement(self, s: str, k: int) -> int:
        res = 0
        charSet = set(s)

        for c in charSet:
            count = l = 0
            for r in range(len(s)):
                if s[r] == c:
                    count += 1
                while (r-l+1)-count > k: # length of current window - count is more than k (invalid)
                    if s[l] == c:
                        count -= 1
                    l += 1
                res = max(res, r-l+1)
        return res

# Optimal : O(n)
class Solution:
    def characterReplacement(self, s: str, k: int) -> int:
        count = {}
        res = 0

        left = 0
        maxFreq = 0
        for r in range(len(s)):
            count[s[r]] = 1 + count.get(s[r], 0) # update count of current char
            maxFreq = max(maxFreq, count[s[r]])
# if sliding window has more elements than k, remove s[left] from count{}
            while (r - left + 1 ) - maxFreq > k:
                count[s[left]] -= 1
                left += 1
            res = max(res, r - left + 1)
        return res
