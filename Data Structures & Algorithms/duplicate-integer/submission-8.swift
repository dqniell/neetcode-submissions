class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        let seen = Set(nums)
        return seen.count < nums.count

    }
}
