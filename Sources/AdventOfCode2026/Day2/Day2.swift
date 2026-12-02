
struct Day2 {

    static let path: [Character] = ["r", "o", "y", "g", "b", "v"]


    static func part1() -> Solution<Int> {

        let testInput = """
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
        var currIndex = 0
        var traversalAmount = 0
        for char in testInput {
            let (newIndex, amountTraversed) = traverse(from: currIndex, to: char)
            currIndex = newIndex
            traversalAmount += amountTraversed
        }

        return Solution(value: traversalAmount)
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
}
