class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        if s.count != t.count { 
            return false
        }
        
        var counts: [Int] = Array(repeating: 0, count: 26)
        let sArray = Array(s)
        let tArray = Array(t)

        for i in 0..<s.count { 
            counts[Int(sArray[i].asciiValue!) - 97] += 1
            counts[Int(tArray[i].asciiValue!) - 97] -= 1
        }

        for val in counts { 
            if val != 0 { 
                return false
            }
        }
        return true
    }
}
