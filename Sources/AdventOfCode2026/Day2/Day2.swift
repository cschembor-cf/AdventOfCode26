
struct Day2 {

    static let path: [Character] = ["r", "o", "y", "g", "b", "v"]

    static let input = """
        byoobryorrbbvorbrvryvrvyvbbobbbbvborybyryyovborrbbrvvrrrrbboryroooyyrbor\
        bybbbrvvyobvybrbrrrorrybrvbrrroobbbobrbyovyvvrvybybbyyrrrbbvybbbrrrvobov\
        bbrbvyryyybyobyrvybbrvbrbbbryorybrobrvboyyyoovbboryvbvrbbvborrboovobrorr\
        rvyoryyvbvrbyyvryrorvbbbrvbrbyoorrvoobvryyvryyyyvooryrbbbbbobbyyvvrrryyo\
        bbbbbryyrbybrrrorrobyrvyyyoovybobbbbbroobyoyrrobryboyrbroyyvyyorobbyrrob\
        rrbrrrorvovryvoorvvvyrbbbybbvrvvbbrbyroybyvvrrbbvrvbbvrrvorrryrbbrvboybr\
        ybobbyorbvbrbrrbbyorryyyrobobryoyvbboobbvboorvryooybvvobbrrybryyroyrrbry\
        oroybrrybrvooybobbyrrrobrbvroryrroyrooobovrybbrobyrobrroryyrryoybrrryovv\
        ryrrbovbbovbbybyrvvorovboroyryvbvvvyobbrbbvyoovbvvvborybrbyyroobyvoovvoy\
        yyvrovrororvovbbyrbybbbbyobborvvbyooryrvbrvroovrrbvvyyvyovryvyvbybvrrrby\
        robrvvoboryybrrbrborvvvyyyrorbyrrrobyvbrrbbyroobrybrybyobyovyrobyrrbybrb\
        rbvvbrbrbyrrvrbyvvvvrobbbybyrobryobovryyrybbvoryyrooybrvoyrrvoybybrvbbbr\
        brbrrrbrrbbrbybbrvvvybyvroyyrryybrrrryorbobbrrrvbrbbbbboyrrvobyyyobvvoov\
        yobrooyrvbyvor
        """

    static func part1() -> Solution<Int> {
        return Solution(value: getTraversalAmount(for: input))
    }

    static func part2() -> Solution<Int> {
        var countDict = constructFrequencyDict(for: input)
        var newInput = ""
        var currChar = path[0]
        for _ in 0..<input.count {
            let furthestChar = getFurthestChar(for: currChar, dict: countDict)
            newInput += String(furthestChar)
            countDict[furthestChar] = countDict[furthestChar, default: 1] - 1
            currChar = furthestChar
        }

        return Solution(value: getTraversalAmount(for: newInput))
    }

    private static func getTraversalAmount(for str: String) -> Int {
        var currIndex = 0
        var traversalAmount = 0
        for char in str {
            let (newIndex, amountTraversed) = traverse(from: currIndex, to: char)
            currIndex = newIndex
            traversalAmount += amountTraversed
        }

        return traversalAmount
    }

    private static func traverse(from index: Int, to char: Character) -> (Int, Int) {
        guard path[index] != char else { return (index, 6) }

        var curr = index
        var amountTraversed = 0
        while path[curr] != char {
            if curr == path.count - 1 {
                curr = 0
            } else {
                curr += 1
            }
            amountTraversed += 1
        }

        return (curr, amountTraversed)
    }

    private static func constructFrequencyDict(for string: String) -> [Character: Int] {
        var dict = [Character: Int]()
        for char in string {
            dict[char] = dict[char, default: 0] + 1
        }

        return dict
    }

    private static func getFurthestChar(for char: Character, dict: [Character: Int]) -> Character {
        guard dict[char] == nil || dict[char] == 0 else { return char }
        let currIndex = path.firstIndex(of: char) ?? 0
        var distance = 5 
        var nextFurthestIndex = (currIndex + distance) % 6
        while dict[path[nextFurthestIndex]] == nil {
            distance -= 1
            nextFurthestIndex = (currIndex + distance) % 6
        }

        return path[nextFurthestIndex]
    }
}
