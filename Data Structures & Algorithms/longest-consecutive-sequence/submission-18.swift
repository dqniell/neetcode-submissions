class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        //return the len of the longest consecutive sequene of elemtns that can be formed!
        let numSet = Set<Int>(nums)
        var longest = 0
        //[2, 20, 4, 10, 3, 4, 5]
        //2, 20, 4, 10, 3, 4, 5]
        for num in numSet {
            guard !numSet.contains(num - 1) else {continue}
            var length = 1
            while numSet.contains(num + length) {
                length += 1
            }
            longest = max(length, longest)
        }
        return longest
    }
}
