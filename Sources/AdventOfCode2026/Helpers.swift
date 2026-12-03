//
//  Helpers.swift
//  AdventOfCode2026
//
//  Created by connor.schembor on 12/1/26.
//

import Foundation

func parse(fileName: String) -> [String] {
    guard let contentUrl = Bundle.module.url(forResource: fileName, withExtension: "txt"),
          let content = try? String(contentsOf: contentUrl, encoding: .utf8)
    else {
        fatalError("Could not read file: \(fileName)")
    }

    return content.components(separatedBy: .newlines).filter { !$0.isEmpty }
}

struct Coordinate: CustomStringConvertible {
    let x: Int
    let y: Int

    var description: String {
        "X: \(x), Y: \(y)"
    }
}
