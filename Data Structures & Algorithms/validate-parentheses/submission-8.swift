class Solution {
    func isValid(_ s: String) -> Bool {
        var pairs: [Character : Character] = [
            ")" : "(", 
            "]" : "[",
            "}" : "{"
        ]
        var stack: [Character] = []
        let sArray = Array(s)
        for bracket in s {
            if pairs[bracket] != nil {
                if pairs[bracket] == stack.last {
                    stack.removeLast()
                } else {
                    return false
                }
            } else {
                stack.append(bracket)
            }
        }

        return stack.isEmpty

    }
}
