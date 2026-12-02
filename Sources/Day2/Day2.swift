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

    let initialCost = costMap[String(["r", input.first!])]!
    let cost = input.windows(ofCount: 2).reduce(initialCost) { result, value in
        print(value, costMap[String(value)]!)
        return result + costMap[String(value)]!
    }
    print(cost)
}

public func partTwo() {

}
