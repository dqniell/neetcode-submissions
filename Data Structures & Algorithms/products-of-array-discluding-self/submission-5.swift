class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        //integer array nums, output[i] is the product of all of the elements in num except nums[i]
        //left product and right product
        //[1, 2, 4, 6]
        //[1, 1, 2, 8]
        //[48, 24, 6, 1]
        //[48, 24, 12, 8]
        var leftArray = Array(repeating: 1, count: nums.count)
        var rightArray = Array(repeating: 1, count: nums.count)
        var result = Array(repeating: 0, count: nums.count)
        for i in 1..<nums.count {
            leftArray[i] = leftArray[i - 1] * nums[i - 1]
        }
        for i in stride(from: nums.count - 2, through: 0, by: -1) {
            rightArray[i] = rightArray[i + 1] * nums[i + 1]
        }
        for i in 0..<nums.count {
            result[i] = rightArray[i] * leftArray[i]
        }
        return result

    }
}
