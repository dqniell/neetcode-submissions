class Solution {
    func threeSum(_ nums: [Int]) -> [[Int]] {
        //return all i, j, k st nums[i] + nums[j] + nums[k] == 0
        //[-1, 0, 1, 2, -1, 4]
        //fixed point at i? and then have l and r
        var output: [[Int]] = []
        let nums = nums.sorted()

        for i in 0..<nums.count {
            //nums[i] = nums[j] + nums[k]
            var l = i + 1
            var r = nums.count - 1
            if i > 0 && nums[i] == nums[i - 1] {
                continue
            }

            while l < r {
                let currentSum = nums[i] + nums[l] + nums[r]
                if currentSum < 0 {
                    l += 1
                } else if currentSum > 0 {
                    r -= 1
                } else {
                    output.append([nums[i], nums[l], nums[r]])
                    l += 1
                    r -= 1
                    while l < r && nums[l] == nums[l - 1] {
                        l += 1
                    }
                }
            }
        }
        return output
    }
}
