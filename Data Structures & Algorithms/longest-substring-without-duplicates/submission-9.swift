class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        //s, find the length of the longest substring without duplicate characters
        var l = 0
        var seen = Set<Character>()
        let sArray = Array(s)
        var maxLength = 0
        for r in 0..<s.count {
            while seen.contains(sArray[r]) {
                seen.remove(sArray[l])
                l += 1
            }
            seen.insert(sArray[r])
            maxLength = max(maxLength, r - l + 1)
        }
        return maxLength
    }
}
