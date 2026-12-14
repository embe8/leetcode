# recursive solution with base case of nums[middle] == target and left > right
# time complexity O(log n)
class Solution:
    def binary_search(self, left: int, right: int, nums: List[int], target: int)-> int:
        if left > right: # left exceeds right
            return -1
        middle = left + (right - left) // 2 # avoid overflow
        #base case
        if nums[middle] == target:
            return middle
        if nums[middle] < target: # if it's less than target pass the right side of the array (target can only be found on the right)
            return self.binary_search(middle + 1, right, nums, target)
        return self.binary_search(left, middle-1, nums, target) # else pass the left side
    def search(self, nums: List[int], target: int) -> int:
        return self.binary_search(0, len(nums)-1, nums, target)
# iterative
class Solution:
    def search(self, nums: List[int], target: int) -> int:
        # initialize
        left, right = 0, len(nums)-1
        
        while left <= right:
            middle = left + ((right - left) // 2)
            if nums[middle] < target:
                left = middle + 1
            elif nums[middle] > target:
                right = middle - 1
            else:
                return middle
        return -1
        
        
