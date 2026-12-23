# Time complexity O(1) for set, O(log n) for get
class TimeMap:

    def __init__(self):
        self.keyStore = {} # key: list of [val, timestamp]
        
    def set(self, key: str, value: str, timestamp: int) -> None:
        if key not in self.keyStore:
            # create empty array
            self.keyStore[key] = []
        # else use key to know where to append value + time stamp
        self.keyStore[key].append([value, timestamp])
        
    def get(self, key: str, timestamp: int) -> str:
        res = ""
        values = self.keyStore.get(key, [])
        l, r = 0, len(values)- 1

        while l <= r:
            m = (l + r) // 2
            if values[m][1] <= timestamp:
                res = values[m][0] # values[m] corresponds to the pair [value, timestamp], 
                #values[m][0] to value and [m][1] to timestamp alone
                l = m + 1
            else:
                r = m - 1
        return res
        
