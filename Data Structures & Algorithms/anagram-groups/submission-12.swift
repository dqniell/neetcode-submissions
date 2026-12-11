class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        //group all anagrams together
        //use the count array as the key? if it matches, appedn it
        var dict: [[Int] : [String]] = [:]
        for word in strs {
            var wordArray = Array(word)
            var count = Array(repeating: 0, count: 26)
            for i in 0..<wordArray.count {
                count[Int(wordArray[i].asciiValue! - 97)] += 1
            }
            dict[count, default: []].append(word)
        }
        return Array(dict.values)
    }
}
