class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        //so given an integer array nums, i need to return true if there are duplicates in the array
        var seen = Set<Int>()
        for num in nums {
            if seen.contains(num) {
                return true
            }
            seen.insert(num)
        }
        return false
    }
}
