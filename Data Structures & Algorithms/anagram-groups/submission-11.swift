class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var freqToLists: [[Int] : [String]] = [:]
        for word in strs { 
            var count = Array(repeating: 0, count: 26)
            for charcter in word { 
                count[Int(charcter.asciiValue! - 97)] += 1
            }
            freqToLists[count, default: []].append(word)
        }
        return Array(freqToLists.values)
    }
}
