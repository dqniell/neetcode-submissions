class Solution:
    def topKFrequent(self, nums: List[int], k: int) -> List[int]:
        frequency_map = {}
        for num in nums: 
            frequency_map[num] = frequency_map.get(num, 0) + 1
        
        min_heap = []
        for num in frequency_map.keys(): 
            heapq.heappush(min_heap, (frequency_map[num], num))
            if len(min_heap) > k: 
                heapq.heappop(min_heap)
        
        result = []
        for i in range(k):
            result.append(heapq.heappop(min_heap)[1])
        return result
        