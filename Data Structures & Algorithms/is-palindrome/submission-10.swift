class Solution {
    func isPalindrome(_ s: String) -> Bool {
        var left = 0
        var right = s.count - 1
        let charsS = Array(s)

        while left < right { 
            while left < right && !charsS[left].isAlphanumeric {
                left += 1
            }
            while left < right && !charsS[right].isAlphanumeric { 
                right -= 1
            }
            if charsS[left].lowercased() != charsS[right].lowercased() { 
                return false
            }
            left += 1
            right -= 1
        }

        return true
    }
}

extension Character { 
    var isAlphanumeric: Bool { 
        return isLetter || isNumber
    }
}
