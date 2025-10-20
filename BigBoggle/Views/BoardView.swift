//
//  BoardView.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import SwiftUI

struct BoardView: View {
    @ObservedObject var viewModel: GameViewModel

    var body: some View {
        GeometryReader { geometry in
            VStack(spacing: 8) {
                ForEach(0..<5, id: \.self) { row in
                    HStack(spacing: 8) {
                        ForEach(0..<5, id: \.self) { col in
                            TileView(tile: viewModel.board[row][col])
                        }
                    }
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(Color.clear)
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { value in
                        viewModel.selectTile(at: value.location, in: geometry)
                    }
                    .onEnded { _ in
                        viewModel.submitWord()
                    }
            )
        }
        .frame(height: 340)
    }
}
