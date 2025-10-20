//
//  TileView.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import SwiftUI

struct TileView: View {
    let tile: Tile

    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(tile.isSelected ? Color.blue : Color.white)
                .shadow(color: .gray.opacity(0.3), radius: 2, x: 0, y: 2)

            Text(tile.letter)
                .font(.system(size: tile.letter.count > 1 ? 20 : 28, weight: .bold))
                .foregroundColor(tile.isSelected ? .white : .black)
                .rotationEffect(.degrees(tile.rotation.angle))
        }
        .frame(width: 60, height: 60)
    }
}
