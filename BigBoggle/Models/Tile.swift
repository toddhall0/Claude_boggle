//
//  Tile.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import Foundation

struct Tile: Identifiable, Equatable {
    let id = UUID()
    let letter: String  // Can be "A" or "Qu" or "Th" or "An"
    let row: Int
    let column: Int
    let rotation: TileRotation  // Random rotation for visual display
    var isSelected: Bool = false

    static func == (lhs: Tile, rhs: Tile) -> Bool {
        return lhs.id == rhs.id
    }
}
