class Solution {
    func wiggleSort(_ nums: inout [Int]) {

        let sorted = nums.sorted()
        let n = nums.count

        var small = (n - 1) / 2
        var large = n - 1

        for i in 0..<n {

            if i % 2 == 0 {
                nums[i] = sorted[small]
                small -= 1
            } else {
                nums[i] = sorted[large]
                large -= 1
            }
        }
    }
}