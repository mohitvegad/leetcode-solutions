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
    func accountsMerge(_ accounts: [[String]]) -> [[String]] {

        let n = accounts.count
        let dsu = DSU(n)

        var emailToAccounts: [String: Int] = [:]

        for i in 0..<n {
            for j in 1..<accounts[i].count {
                let email = accounts[i][j]

                if let value = emailToAccounts[email] {
                    dsu.union(i, value)
                } else {
                    emailToAccounts[email] = i
                }
            }
        }

        var mergedEmails: [Int: [String]] = [:]

        for (email, accountIndex) in emailToAccounts {
            let root = dsu.find(accountIndex)

            mergedEmails[root, default: []].append(email)
        }

        var result: [[String]] = []

        for (root, emails) in mergedEmails {
            let sortedEmails = emails.sorted()
            let name = accounts[root][0]

            result.append([name] + sortedEmails)
        }

        return result
    }
}
