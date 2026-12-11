class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        //given an array of integers nums and an integer target, return i, j st nums[i] + nums[j] = target
        //dict that

        var dict: [Int : Int] = [:]
        for (i, j) in nums.enumerated() {
            let difference = target - j
            if let index = dict[difference] {
                return [index, i]
            }
            dict[j] = i
        }
        return []
    }
}
