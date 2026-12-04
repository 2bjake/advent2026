import Algorithms
import AdventUtilities

typealias Vector = (row: Int, col: Int)
func rotateClockwise(_ vector: inout Vector) {
    vector = (row: vector.col, col: -vector.row)
}

func treeSquareCount(in grid: [[Character]], topLeft: Position, withRotation: Bool = false) -> Int {
    var count = 0

    var positions = [Position]()
    if withRotation {
        positions = grid.allPositions.filter { $0.col > topLeft.col && $0.row >= topLeft.row && grid[$0] == "#" }
    } else {
        positions = grid.positionsInRow(topLeft.row).filter { $0.col > topLeft.col && grid[$0] == "#" }
    }

    for topRight in positions {
        var vector = (row: topRight.row - topLeft.row, col: topRight.col - topLeft.col)
        rotateClockwise(&vector)
        let bottomRight = topRight + vector
        rotateClockwise(&vector)
        let bottomLeft = bottomRight + vector

        if grid.element(atPosition: bottomLeft) == "#" && grid.element(atPosition: bottomRight) == "#" {
            count += 1
        }
    }
    return count
}

public func partOne() {
    let grid = input.split(separator: "\n").map(Array.init)
    var withoutRotationCount = 0
    var withRotationCount = 0
    for position in grid.allPositions where grid[position] == "#" {
        withoutRotationCount += treeSquareCount(in: grid, topLeft: position)
        withRotationCount += treeSquareCount(in: grid, topLeft: position, withRotation: true)
    }
    print(withoutRotationCount) // 366
    print(withRotationCount) // 1696
}

public func partTwo() {
}
