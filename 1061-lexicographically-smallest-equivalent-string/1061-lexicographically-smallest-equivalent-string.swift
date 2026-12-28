class DSU {
    var parent: [Int]
    var rank: [Int]

    init(_ n: Int) {
        parent = Array(0..<n)
        rank = Array(repeating: 0, count: n)
    }

    func find(_ x: Int) -> Int {
        if parent[x] != x {
            parent[x] = find(parent[x])
        }
        return parent[x]
    }

    func union(_ x: Int, _ y: Int) {
        let rootX = find(x)
        let rootY = find(y)

        if rootX == rootY {
            return
        }

        if rank[rootX] < rank[rootY] {
            parent[rootX] = rootY
        } else if rank[rootX] > rank[rootY] {
            parent[rootY] = rootX
        } else {
            parent[rootY] = rootX
            rank[rootX] += 1
        }
    }

    
}

class Solution {
    func smallestEquivalentString(_ s1: String, _ s2: String, _ baseStr: String) -> String {

        let dsu = DSU(26)

       for (char1, char2) in zip(s1, s2) {
        let index1 = Int(char1.asciiValue!) - 97
        let index2 = Int(char2.asciiValue!) - 97

        dsu.union(index1, index2)
       }

       var result = ""

        for char in baseStr {
            let index = Int(char.asciiValue!) - 97
            let root = dsu.find(index)

            var smallest = index

            for i in 0..<26 {
                if dsu.find(i) == root {
                    smallest = min(smallest, i)
            }
            }

            result.append(Character(UnicodeScalar(smallest + 97)!))
    }

    return result
    }
}