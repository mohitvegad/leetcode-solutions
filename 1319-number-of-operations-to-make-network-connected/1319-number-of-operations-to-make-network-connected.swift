class Solution {
    func makeConnected(_ n: Int, _ connections: [[Int]]) -> Int {

        if connections.count < n - 1 {
            return -1
        }

        var adj = Array(repeating: [Int](), count: n)

        for connection in connections {
            let u = connection[0]
            let v = connection[1]

            adj[u].append(v)
            adj[v].append(u)
        }

        var visited = Array(repeating: false, count: n)

        var components = 0

        for i in 0..<n {

            if !visited[i] {
                components += 1

                var queue = [Int]()
                queue.append(i)
                visited[i] = true

                while !queue.isEmpty {
                    let node = queue.removeFirst()

                    for neighbor in adj[node] {
                        if !visited[neighbor] {
                            visited[neighbor] = true
                            queue.append(neighbor)
                        }
                    }
                }
            }
        }

        return components - 1
    }
}