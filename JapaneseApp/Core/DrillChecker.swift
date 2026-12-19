import Foundation

/// Checks answers to grammar exercises.
enum DrillChecker {
    /// For fill and choose drills: is this option the answer?
    static func isCorrect(_ drill: Drill, choice: String) -> Bool {
        guard drill.type != .order else { return false }
        return choice == drill.answer
    }

    /// For order drills: is this sequence of tiles the right order, or an accepted alternative?
    static func isCorrect(_ drill: Drill, order: [String]) -> Bool {
        guard drill.type == .order, let tiles = drill.tiles else { return false }
        return ([tiles] + (drill.alternatives ?? [])).contains(order)
    }

    /// Tile indices in a shuffled order that is never already the answer, when the drill has more than one tile.
    static func shuffledTiles<R: RandomNumberGenerator>(for drill: Drill, using rng: inout R) -> [Int] {
        let indices = Array((drill.tiles ?? []).indices)
        guard indices.count > 1 else { return indices }
        var order = indices
        repeat { order.shuffle(using: &rng) } while order == indices
        return order
    }
}
