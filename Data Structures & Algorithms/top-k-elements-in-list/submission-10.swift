struct NumFreq: Comparable {
    let num: Int
    let freq: Int
    static func < (lhs: NumFreq, rhs: NumFreq) -> Bool {
        return lhs.freq < rhs.freq
    }
}

class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        //return the k most frequent elements in the array
        //make a counter, and push the tuple onto the min heap, and pop the head whenevr its longer
        var heap = Heap<NumFreq>()
        var counts: [Int : Int] = [:]
        for num in nums {
            counts[num, default: 0] += 1
        }
        for (num, freq) in counts {
            heap.insert(NumFreq(num: num, freq: freq))
            if heap.count > k {
                heap.removeMin()
            }
        }
        var result: [Int] = []
        while !heap.isEmpty {
            result.append(heap.removeMin().num)
        }
        return result
    }
}
