class Solution:
    def minEatingSpeed(self, piles: List[int], h: int) -> int:
        left, right = 1, max(piles)
        res = right
        while left <= right:
            # let mid be the current speed to test
            k = (left + right) // 2
            totalTime = 0
            # compute total hours needed using this speed
            # think time = distance/time
            for p in piles:
                totalTime += math.ceil(float(p)/k)
            # if total hours within allowed time h, record it
            if totalTime <= h:
                res = k
            # try to find a smaller k
                right = k - 1
            # too slow, search right half so move left to right
            else:
                left = k + 1
            # find a smaller working speed in the left half
        return res



        
