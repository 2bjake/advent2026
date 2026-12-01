import Algorithms
import AdventUtilities

enum ProductType { case max, min }

func findProduct(ofType type: ProductType) -> Int {
    input.split(separator: "\n").occurrenceCounts()
        .max(count: 3, sortedBy: sorter(for: \.count, by: type == .max ? (<) : (>)))
        .map(\.element)
        .compactMap(Int.init)
        .reduce(1, *)
}

public func partOne() {
    print(findProduct(ofType: .max)) // 76923790
}

public func partTwo() {
    print(findProduct(ofType: .min)) // 117046800
}
