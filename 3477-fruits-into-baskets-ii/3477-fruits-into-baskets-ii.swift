
class Solution {
    func numOfUnplacedFruits(_ fruits: [Int], _ baskets: [Int]) -> Int {
        var used = Array(repeating: false, count: baskets.count)
        var unplaced = 0

        for fruit in fruits {
            var placed = false

            for i in 0..<baskets.count {
                if !used[i] && baskets[i] >= fruit {
                    used[i] = true
                    placed = true
                    break
                }
            }

            if !placed {
                unplaced += 1
            }
        }

        return unplaced
    }
}
