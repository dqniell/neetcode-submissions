class Solution {
    func isValid(_ s: String) -> Bool {
        var stack: [Character] = []
        var pairs: [Character : Character] = [
            ")" : "(", 
            "}" : "{",
            "]" : "["
        ]
        var sArray = Array(s)
        //the most recently added thing in teh stack must be the first one closed
        for bracket in sArray { 
            //checks if bracket is a closing bracket
            if pairs[bracket] != nil { 
                if stack.last == pairs[bracket] { 
                    stack.removeLast()
                } else { 
                    return false
                }
            } else { 
                //if opening bracket, append 
                stack.append(bracket)
            }
        }

        return stack.isEmpty

        

    }
}
