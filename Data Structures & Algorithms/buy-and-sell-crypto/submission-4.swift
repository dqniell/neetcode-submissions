class Solution {
    func maxProfit(_ prices: [Int]) -> Int {
        var l = 0
        var maxProfit = 0 
        var profit = 0
        for r in 0..<prices.count { 
            if prices[r] > prices[l] { 
                profit = prices[r] - prices[l]
            } else { 
                l = r
            }
            maxProfit = max(maxProfit, profit)
        }
        return maxProfit
    }
}
