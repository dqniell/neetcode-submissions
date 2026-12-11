class Solution {
    func characterReplacement(_ s: String, _ k: Int) -> Int {
        //given a string s consisting of only uppercase english characters and and integer k
        //choose up to k chars of the string and replace them with any other uppercase english
        //XYYX, k = 2; we need to take a look at the window and calc the most frequent character
        //current window - most frequent <= k, you can do
        var l = 0
        var output = 0
        var freq: [Character : Int] = [:]
        var maxf = 0
        var sArray = Array(s)
        for r in 0..<s.count {
            freq[sArray[r], default: 0] += 1
            maxf = max(maxf, freq[sArray[r]]!)
            while (r - l + 1) - maxf > k {
                freq[sArray[l], default: 0] -= 1
                l += 1
            }
            output = max(output, (r - l + 1))
        }
        return output
    }
}
