
class Solution {
    func mergeSimilarItems(_ items1: [[Int]], _ items2: [[Int]]) -> [[Int]] {
        var weights = [Int: Int]()

        for item in items1 {
            weights[item[0], default: 0] += item[1]
        }

        for item in items2 {
            weights[item[0], default: 0] += item[1]
        }

        var keys = weights.keys.sorted()
        var ret = keys.map { value in 
                [value, weights[value]!] }

        return ret
            
        }
    }

