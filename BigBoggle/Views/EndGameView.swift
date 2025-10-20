//
//  EndGameView.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import SwiftUI

struct EndGameView: View {
    @ObservedObject var viewModel: GameViewModel
    @Binding var isPresented: Bool

    var body: some View {
        VStack(spacing: 20) {
            Text("Game Over!")
                .font(.largeTitle)
                .fontWeight(.bold)

            Text("Final Score")
                .font(.title2)
                .foregroundColor(.secondary)

            Text("\(viewModel.score)")
                .font(.system(size: 72, weight: .bold))
                .foregroundColor(.blue)

            Divider()
                .padding(.horizontal)

            VStack(alignment: .leading, spacing: 10) {
                Text("Words Found: \(viewModel.foundWords.count)")
                    .font(.headline)

                if !viewModel.foundWordsList.isEmpty {
                    ScrollView {
                        LazyVStack(alignment: .leading, spacing: 5) {
                            ForEach(viewModel.foundWordsList, id: \.self) { word in
                                HStack {
                                    Text(word)
                                        .font(.body)
                                    Spacer()
                                    Text("+\(viewModel.calculateScore(wordLength: word.count))")
                                        .font(.caption)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                        .padding(.horizontal)
                    }
                    .frame(maxHeight: 200)
                }
            }
            .padding()
            .background(Color.gray.opacity(0.1))
            .cornerRadius(10)

            Spacer()

            Button(action: {
                isPresented = false
                viewModel.startNewGame()
            }) {
                Text("New Game")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(10)
            }
            .padding(.horizontal)
        }
        .padding()
    }
}
