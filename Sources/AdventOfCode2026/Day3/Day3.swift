
struct Day3 {

    ///
    /// .##..
    /// .##.#
    /// .....
    /// #.##.
    /// ..##.
  
    static func part1() -> Solution<Int> {
        var numSquares = 0
        let inputLines = parse(fileName: "Day3")
        let input = parseInput(lines: inputLines)

        for y in 0..<input.count {
            for x in 0..<input[y].count {
                guard input[y][x] == "#" else { continue }
                let topLeft = Coordinate(x: x, y: y)
                numSquares += computeNumberOfSquares(topLeft: topLeft, input: input)
            }
        }

        return Solution(value: numSquares)
    }

    private static func parseInput(lines: [String]) -> [[Character]] {
        var map = [[Character]]()
        for i in 0..<lines.count {
            var tempLine = [Character]()
            for char in lines[i] {
                tempLine.append(char)
            }
            map.append(tempLine)
        }

        return map
    }

    private static func computeNumberOfSquares(topLeft: Coordinate, input: [[Character]]) -> Int {
        var numSquares = 0
        var topRight = Coordinate(x: topLeft.x + 1, y: topLeft.y)
        var bottomLeft = Coordinate(x: topLeft.x, y: topLeft.y + 1)
        var bottomRight = Coordinate(x: topLeft.x + 1, y: topLeft.y + 1)


        while inBounds(topRight: topRight, bottomRight: bottomRight, input: input) {
            if input[topRight.y][topRight.x] == "#" &&
                input[bottomLeft.y][bottomLeft.x] == "#" &&
                input[bottomRight.y][bottomRight.x] == "#" 
            {
                numSquares += 1
            }

            topRight = Coordinate(x: topRight.x + 1, y: topRight.y)
            bottomLeft = Coordinate(x: bottomLeft.x, y: bottomLeft.y + 1)
            bottomRight = Coordinate(x: bottomRight.x + 1, y: bottomRight.y + 1)
        }

        return numSquares
    }

    private static func inBounds(topRight: Coordinate, bottomRight: Coordinate, input: [[Character]]) -> Bool {
        topRight.x < input[0].count && bottomRight.y < input.count
    }
}
