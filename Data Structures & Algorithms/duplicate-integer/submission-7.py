class Solution:
    def hasDuplicate(self, nums: List[int]) -> bool:
        setOfNums = set(nums)
        return not len(setOfNums) == len(nums)
        