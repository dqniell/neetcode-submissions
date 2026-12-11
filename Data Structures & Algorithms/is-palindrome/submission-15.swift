class Solution {
    func isPalindrome(_ s: String) -> Bool {
        //given s, return if its a palindrome
        var l = 0
        var r = s.count - 1
        let charS = Array(s)

        while l < r {
            while l < r && !charS[l].isLetter && !charS[l].isNumber {
                l += 1
            }
            while l < r && !charS[r].isLetter && !charS[r].isNumber {
                r -= 1
            }
            if charS[l].lowercased() != charS[r].lowercased() {
                return false
            }
            l += 1
            r -= 1
        }
        return true
    }
}

extension Character {
    var isAlphaNum: Bool {
        return isLetter || isNumber
    }
}
