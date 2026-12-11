class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        //prices[i] on the ith day
        var l = 0
        var profit = 0
        var maxProfit = 0
        for r in 0..<prices.count {
            if prices[r] >= prices[l] {
                profit = prices[r] - prices[l]
            } else {
                l = r
            }
            maxProfit = max(profit, maxProfit)
        }
        return maxProfit
    }
}
