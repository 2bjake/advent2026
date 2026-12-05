import AdventUtilities
import Algorithms
import RegexBuilder

func makeCombos(from source: String) -> [[Instruction]] { 
  let buttons = source.split(separator: " ").compactMap(Instruction.init)
  var combos = [[]] + buttons.map { [$0] }
  let twoPress = product(buttons, buttons).map { [$0.0, $0.1] }
  combos.append(contentsOf: twoPress)
  let threePress = product(twoPress, buttons).map { $0.0 + [$0.1] }
  combos.append(contentsOf: threePress)
  return combos
}

public func partOne() {
  let combos = makeCombos(from: input)
  var uniqueValues: Set = [0]

  for combo in combos {
    var display = 0
    for button in combo {
      display = button.press(display)
    }
    uniqueValues.insert(display)
  }
  print(uniqueValues.reduce(0, +)) // 29137
}

public func partTwo() {
  let buttons = input.split(separator: " ").compactMap(Instruction.init)
  var frontier: Set = [0]
  var explored: Set<Int> = []
  
  while let startDisplay = frontier.popFirst() {
    explored.insert(startDisplay)
    
    for button in buttons {
      let newDisplay = button.press(startDisplay)
      guard newDisplay / 10000 == 0 && newDisplay.notIn(explored) else { continue }
      frontier.insert(newDisplay)
    }
  }
  
  print(explored.reduce(0, +)) // 39690633
}
