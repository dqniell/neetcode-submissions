class Solution {
    func lengthOfLongestSubstring(_ s: String) -> Int {
        var seen = Set<Character>()
        var l = 0 
        var sArray = Array(s)
        var longest = 0

        for r in 0..<s.count { 
            while seen.contains(sArray[r]) {
                seen.remove(sArray[l])
                l += 1
            } 
            seen.insert(sArray[r])
            longest = max(longest, r - l + 1)
        }

        return longest

    }
}
