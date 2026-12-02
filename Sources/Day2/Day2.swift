import Algorithms

func makeCostMap() -> [String: Int] {
    let waypoints = Array("roygbv")

    let wayPointPositions = waypoints.enumerated().reduce(into: [Character: Int]()) { result, value in
        result[value.element] = value.offset
    }

    var costMap = [String: Int]()
    costMap = waypoints.reduce(into: costMap) { result, value in
        result["\(value)\(value)"] = 6
    }

    costMap = waypoints.permutations(ofCount: 2).reduce(into: costMap) { result, value in
        var cost = wayPointPositions[value.last!]! - wayPointPositions[value.first!]!
        if cost < 0 { cost += 6 }
        result[String(value)] = cost
    }

    return costMap
}

public func partOne() {
    let costMap = makeCostMap()

    let cost = "r\(input)".windows(ofCount: 2).reduce(0) { result, value in
        return result + costMap[String(value)]!
    }
    print(cost) // 3690
}

public func partTwo() {
    let costMap = makeCostMap()

    var counts = input.reduce(into: [Character: Int]()) { result, value in result[value, default: 0] += 1 }

    var cost = counts["r", default: 0] * 6
    counts["r"] = nil
    var location = Character("r")

    var waypoints = ArraySlice("oygbv")
    while let waypoint = waypoints.popLast() {
        guard let count = counts[waypoint], count > 0 else { continue }
        cost += costMap["\(location)\(waypoint)"]!
        cost += (counts[waypoint]! - 1) * 6
        location = waypoint
    }

    print(cost) // 6115
}
