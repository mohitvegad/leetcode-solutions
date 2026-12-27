
class Solution {
    func sortArrayByParityII(_ nums: [Int]) -> [Int] {
        var nums = nums
        var evenIndex = 0
        var oddIndex = 1

        while evenIndex < nums.count && oddIndex < nums.count {

            if nums[evenIndex] % 2 == 0 {
                evenIndex += 2
            } else if nums[oddIndex] % 2 == 1 {
                oddIndex += 2
            } else {
                nums.swapAt(evenIndex, oddIndex)
                evenIndex += 2
                oddIndex += 2
            }
        }

        return nums
    }
}
