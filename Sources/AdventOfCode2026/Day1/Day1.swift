//
//  Solution.swift
//  AdventOfCode2026
//
//  Created by connor.schembor on 12/1/26.
//

struct Solution<T>: CustomStringConvertible {
    let value: T

    var description: String {
        """
        ********************
        *    Solution:     *
        ********************
        \(value)
        """
    }
}

struct Day1 {

    static func part1() -> Solution<Int> {
        let inputLines = parseFile("Input")
        let countDict = constructCountDict(from: inputLines)
        let sortedKeyValues = countDict.sorted { right, left in
            right.value > left.value
        }

        let solution = sortedKeyValues[0].key * sortedKeyValues[1].key * sortedKeyValues[2].key 
        return Solution(value: solution)
    }

    static func part2() -> Solution<Int> {
        let inputLines = parseFile("Input")
        let countDict = constructCountDict(from: inputLines)
        let sortedKeyValues = countDict.sorted { right, left in
            right.value < left.value
        }

        let solution = sortedKeyValues[0].key * sortedKeyValues[1].key * sortedKeyValues[2].key 
        return Solution(value: solution)    }

    private static func parseFile(_ name: String) -> [Int] {
        parse(fileName: name).compactMap { Int($0) }
    }

    private static func constructCountDict(from lines: [Int]) -> [Int: Int] {
        var countDict = [Int: Int]()
        lines.forEach { id in
            countDict[id] = countDict[id, default: 0] + 1
        }

        guard lines.count >= 3 else {
            fatalError("Input size is too small")
        }

        return countDict
    }
}
