//
//  Instructions.swift
//  AdventOfCode
//
//  Created by Jake Foster on 12/5/26.
//

import AdventUtilities
import RegexBuilder

//[9]
let appendRegex = Regex {
  "["
  Capture.int
  "]"
}

//[*9]
let mulRegex = Regex {
  "[*"
  Capture.int
  "]"
}

// [/2] 
let divRegex = Regex {
  "[/"
  Capture.int
  "]"
}

//[1->9] 
let replaceRegex = Regex {
  "["
  Capture { OneOrMore(.digit) } transform: { String($0) }
  "->"
  Capture { OneOrMore(.digit) } transform: { String($0) }
  "]"
}

//[oct] 
let octRegex = Regex { "[oct]" }

//[bksp]
let bkspRegex = Regex { "[bksp]"}

enum Instruction {
  case append(Int)
  case mul(Int)
  case div(Int)
  case replace(String, String)
  case oct
  case bksp
}

extension Instruction {
  init?(source: Substring) {
    if let m = source.wholeMatch(of: appendRegex) { self = .append(m.1) }
    else if let m = source.wholeMatch(of: mulRegex) { self = .mul(m.1) }
    else if let m = source.wholeMatch(of: divRegex) { self = .div(m.1) }
    else if let m = source.wholeMatch(of: replaceRegex) { self = .replace(m.1, m.2) }
    else if source.wholeMatch(of: octRegex) != nil { self = .oct }
    else if source.wholeMatch(of: bkspRegex) != nil { self = .bksp }
    else { return nil }
  }
  
  func press(_ value: Int) -> Int {
    switch self {
      case let .append(i): return value * 10 + i
      case let .mul(i): return value * i
      case let .div(i): return value / i
      case let .replace(i, j): return Int(String(value).replacing(i, with: j))!
      case .oct: return Int(String(value, radix: 8))!
      case .bksp: return value / 10
    }
  }
}
