import Algorithms
import AdventUtilities

func makeMap() -> [Substring: Int] {
    input.split(separator: "\n").reduce(into: [:]) { result, value in
        result[value, default: 0] += 1
    }
}

func findProduct(isMax: Bool) -> Int {
    makeMap()
        .max(count: 3, sortedBy: sorter(for: \.value, by: isMax ? (<) : (>)))
        .map(\.key)
        .compactMap(Int.init)
        .reduce(1, *)
}

public func partOne() {
    print(findProduct(isMax: true)) // 76923790
}

public func partTwo() {
    print(findProduct(isMax: false)) // 117046800
}
