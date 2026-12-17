class Solution {
    func maxSubArray(_ nums: [Int]) -> Int {
        var cur = nums[0], best = nums[0]
        for i in 1..<nums.count {
            cur = max(nums[i], cur + nums[i])
            best = max(best, cur)
        }
        return best
    }
}