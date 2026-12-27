
class Solution {
    func arrayRankTransform(_ arr: [Int]) -> [Int] {
        let sorted = Array(Set(arr)).sorted()

        var ranks = [Int: Int]()

        for (index, value) in sorted.enumerated() {
            ranks[value] = index + 1
        }

        return arr.map { ranks[$0]! }
    }
}
