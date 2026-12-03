class Solution:
    def twoSum(self, nums: List[int], target: int) -> List[int]:
        mapp = {}
        for i, j in enumerate(nums):
            difference = target - nums[i]
            if difference in mapp: 
                return [mapp[difference], i]
            else: 
                mapp[j] = i
