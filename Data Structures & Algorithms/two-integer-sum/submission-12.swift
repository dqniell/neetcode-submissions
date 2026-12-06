class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var mapp: [Int: Int] = [:]
        for (i, j) in nums.enumerated() { 
            let difference = target - j
            if let index = mapp[difference] { 
                return [index, i]
            }
            mapp[j] = i 
        }
        return []

    }
}
