class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        //s and t, return if they r anagrams
        //anagrams if they have the same chars and the same frequency
        guard s.count == t.count else {
            return false
        }
        var count: [Int] = Array(repeating: 0, count: 26)
        let sArray = Array(s)
        let tArray = Array(t)

        for i in 0..<s.count {
            count[Int(sArray[i].asciiValue! - 97)] += 1
            count[Int(tArray[i].asciiValue! - 97)] -= 1
        }

        for num in count {
            if num != 0 {
                return false
            }
        }
        return true
    }
}
