//
//  TileRotation.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import Foundation

enum TileRotation: CaseIterable {
    case degrees0      // Normal
    case degrees90     // Rotated right
    case degrees180    // Upside down
    case degrees270    // Rotated left

    var angle: Double {
        switch self {
        case .degrees0: return 0
        case .degrees90: return 90
        case .degrees180: return 180
        case .degrees270: return 270
        }
    }

    static func random() -> TileRotation {
        return allCases.randomElement()!
    }
}
