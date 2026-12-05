import Algorithms

func checkCodeLength(_ i: Int, for chars: [Character]) -> Bool {
    var constraints = Array(repeating: Character("?"), count: i)

    for chunk in chars.chunks(ofCount: i) {
        let chunk = Array(chunk)
        for i in 0..<chunk.count where chunk[i] != "?" {
            if constraints[i] == "?" {
                constraints[i] = chunk[i]
            } else if constraints[i] != chunk[i] {
                return false
            }
        }
    }
    return true
}

func findShortestCommandLength(_ code: [Character]) -> Int {
    for i in 1..<code.count {
        if checkCodeLength(i, for: code) { return i }
    }
    return code.count
}

public func partOne() {
    let codes = input.split(separator: "\n").map(Array.init)
    let sum = codes.map { findShortestCommandLength($0) }.reduce(0, +)
    print(sum) // 8124
}

public func partTwo() {
    let codes = Array(input.filter { $0 != "\n" })
    print(findShortestCommandLength(codes)) // 1574
}
