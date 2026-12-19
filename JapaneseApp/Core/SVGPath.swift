import Foundation

struct PathPoint: Hashable, Sendable {
    var x: Double
    var y: Double
}

/// A drawing command with absolute coordinates.
enum PathCommand: Hashable, Sendable {
    case move(PathPoint)
    case line(PathPoint)
    case quad(control: PathPoint, to: PathPoint)
    case curve(control1: PathPoint, control2: PathPoint, to: PathPoint)
    case close
}

/// Reads the `d` attribute of an SVG path, enough for the KanjiVG stroke data and the confetti shapes:
/// M L H V C S Q T Z in upper case (absolute) and lower case (relative), with implicit repeats.
/// Arcs (A) are not used by that data and are skipped.
enum SVGPath {
    static func parse(_ d: String) -> [PathCommand] {
        var tokens = Tokenizer(d)
        var commands: [PathCommand] = []
        var current = PathPoint(x: 0, y: 0)
        var start = current
        var lastCubicControl: PathPoint?
        var lastQuadControl: PathPoint?
        var command: Character?

        while let token = tokens.peek() {
            if case let .letter(letter) = token {
                tokens.advance()
                command = letter
                if letter == "Z" || letter == "z" {
                    commands.append(.close)
                    current = start
                    lastCubicControl = nil
                    lastQuadControl = nil
                    command = nil
                    continue
                }
            }
            guard let cmd = command else {
                // A number with no command before it: not a valid path.
                tokens.advance()
                continue
            }
            let relative = cmd.isLowercase
            func point() -> PathPoint? {
                guard let x = tokens.number(), let y = tokens.number() else { return nil }
                return relative ? PathPoint(x: current.x + x, y: current.y + y) : PathPoint(x: x, y: y)
            }
            func reflect(_ control: PathPoint?) -> PathPoint {
                guard let control else { return current }
                return PathPoint(x: 2 * current.x - control.x, y: 2 * current.y - control.y)
            }

            var cubic: PathPoint?
            var quad: PathPoint?
            switch cmd.uppercased() {
            case "M":
                guard let p = point() else { return commands }
                commands.append(.move(p))
                current = p
                start = p
                // Further pairs after a move are lines.
                command = relative ? "l" : "L"
            case "L":
                guard let p = point() else { return commands }
                commands.append(.line(p))
                current = p
            case "H":
                guard let x = tokens.number() else { return commands }
                current = PathPoint(x: relative ? current.x + x : x, y: current.y)
                commands.append(.line(current))
            case "V":
                guard let y = tokens.number() else { return commands }
                current = PathPoint(x: current.x, y: relative ? current.y + y : y)
                commands.append(.line(current))
            case "C":
                guard let c1 = point(), let c2 = point(), let p = point() else { return commands }
                commands.append(.curve(control1: c1, control2: c2, to: p))
                cubic = c2
                current = p
            case "S":
                let c1 = reflect(lastCubicControl)
                guard let c2 = point(), let p = point() else { return commands }
                commands.append(.curve(control1: c1, control2: c2, to: p))
                cubic = c2
                current = p
            case "Q":
                guard let c = point(), let p = point() else { return commands }
                commands.append(.quad(control: c, to: p))
                quad = c
                current = p
            case "T":
                let c = reflect(lastQuadControl)
                guard let p = point() else { return commands }
                commands.append(.quad(control: c, to: p))
                quad = c
                current = p
            case "A":
                // rx ry rotation large-arc sweep x y: skip, drawing a straight line to the end point.
                for _ in 0..<5 { _ = tokens.number() }
                guard let p = point() else { return commands }
                commands.append(.line(p))
                current = p
            default:
                return commands
            }
            lastCubicControl = cubic
            lastQuadControl = quad
        }
        return commands
    }

    /// The smallest box holding every point of the commands, control points included.
    static func bounds(_ commands: [PathCommand]) -> (min: PathPoint, max: PathPoint)? {
        var points: [PathPoint] = []
        for command in commands {
            switch command {
            case let .move(p), let .line(p): points.append(p)
            case let .quad(c, p): points += [c, p]
            case let .curve(c1, c2, p): points += [c1, c2, p]
            case .close: break
            }
        }
        guard let first = points.first else { return nil }
        var lo = first, hi = first
        for p in points {
            lo = PathPoint(x: min(lo.x, p.x), y: min(lo.y, p.y))
            hi = PathPoint(x: max(hi.x, p.x), y: max(hi.y, p.y))
        }
        return (lo, hi)
    }
}

private struct Tokenizer {
    enum Token: Equatable {
        case letter(Character)
        case number(Double)
    }

    private var tokens: [Token] = []
    private var index = 0

    init(_ text: String) {
        let chars = Array(text)
        var i = 0
        while i < chars.count {
            let c = chars[i]
            if c.isLetter && c != "e" && c != "E" {
                tokens.append(.letter(c))
                i += 1
            } else if c.isNumber || c == "-" || c == "+" || c == "." {
                var j = i
                var text = ""
                if chars[j] == "-" || chars[j] == "+" { text.append(chars[j]); j += 1 }
                var sawDot = false
                var sawExponent = false
                while j < chars.count {
                    let d = chars[j]
                    if d.isNumber {
                        text.append(d)
                    } else if d == ".", !sawDot, !sawExponent {
                        sawDot = true
                        text.append(d)
                    } else if (d == "e" || d == "E"), !sawExponent {
                        sawExponent = true
                        text.append(d)
                        if j + 1 < chars.count, chars[j + 1] == "-" || chars[j + 1] == "+" {
                            j += 1
                            text.append(chars[j])
                        }
                    } else {
                        break
                    }
                    j += 1
                }
                if let value = Double(text) { tokens.append(.number(value)) }
                i = max(j, i + 1)
            } else {
                // Spaces and commas separate numbers.
                i += 1
            }
        }
    }

    func peek() -> Token? { index < tokens.count ? tokens[index] : nil }
    mutating func advance() { index += 1 }

    mutating func number() -> Double? {
        guard case let .number(value) = peek() else { return nil }
        index += 1
        return value
    }
}
