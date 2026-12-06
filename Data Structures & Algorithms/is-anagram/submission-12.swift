class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //so strings is an anagram if the two strings have the exact same characters and it occurs the same amount of times
        guard !(s.count != t.count) else {
            return false
        } 
        var sArray = Array(s)
        var tArray = Array(t)
        var count: [Int] = Array(repeating: 0, count: 26)

        for i in 0..<s.count {
            count[Int(sArray[i].asciiValue!) - 97] += 1
            count[Int(tArray[i].asciiValue!) - 97] -= 1
        }

        for num in count { 
            if num != 0 {
                return false
            }
        }
        return true

    }
}
