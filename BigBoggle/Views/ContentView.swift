//
//  ContentView.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    @State private var showingInstructions = false

    var body: some View {
        ZStack {
            // Background
            LinearGradient(
                gradient: Gradient(colors: [Color.blue.opacity(0.1), Color.purple.opacity(0.1)]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 20) {
                // Header: Timer and Score
                HStack {
                    VStack(alignment: .leading) {
                        Text("Time")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text(viewModel.formattedTime)
                            .font(.system(size: 32, weight: .bold, design: .monospaced))
                            .foregroundColor(viewModel.timeRemaining <= 30 ? .red : .primary)
                    }

                    Spacer()

                    VStack(alignment: .trailing) {
                        Text("Score")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        Text("\(viewModel.score)")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.blue)
                    }
                }
                .padding(.horizontal)

                // Current Word Display
                VStack {
                    Text("Current Word")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text(viewModel.currentWordString.isEmpty ? "-" : viewModel.currentWordString)
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.primary)
                        .frame(height: 40)
                }
                .padding(.vertical, 10)
                .frame(maxWidth: .infinity)
                .background(Color.white.opacity(0.7))
                .cornerRadius(10)
                .padding(.horizontal)

                // Game Board
                BoardView(viewModel: viewModel)
                    .padding(.horizontal)

                // Words Found Section
                VStack(alignment: .leading, spacing: 5) {
                    Text("Words Found: \(viewModel.foundWords.count)")
                        .font(.headline)
                        .padding(.horizontal)

                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack {
                            ForEach(viewModel.foundWordsList, id: \.self) { word in
                                Text(word)
                                    .font(.caption)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 5)
                                    .background(Color.green.opacity(0.2))
                                    .cornerRadius(8)
                            }
                        }
                        .padding(.horizontal)
                    }
                }
                .frame(height: 60)

                Spacer()

                // Control Buttons
                HStack(spacing: 20) {
                    Button(action: {
                        if viewModel.isGameActive {
                            viewModel.startNewGame()
                        } else {
                            viewModel.startNewGame()
                        }
                    }) {
                        Text("New Game")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                    }

                    if viewModel.isGameActive {
                        Button(action: {
                            if viewModel.isPaused {
                                viewModel.resumeGame()
                            } else {
                                viewModel.pauseGame()
                            }
                        }) {
                            Text(viewModel.isPaused ? "Resume" : "Pause")
                                .font(.headline)
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.orange)
                                .cornerRadius(10)
                        }
                    }

                    Button(action: {
                        showingInstructions = true
                    }) {
                        Image(systemName: "questionmark.circle")
                            .font(.title2)
                            .foregroundColor(.blue)
                            .frame(width: 50, height: 50)
                            .background(Color.white.opacity(0.7))
                            .cornerRadius(10)
                    }
                }
                .padding(.horizontal)
                .padding(.bottom)
            }

            // Pause Overlay
            if viewModel.isPaused {
                Color.black.opacity(0.5)
                    .ignoresSafeArea()
                    .onTapGesture {
                        viewModel.resumeGame()
                    }

                VStack(spacing: 20) {
                    Text("PAUSED")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)

                    Text("Tap anywhere to resume")
                        .font(.title3)
                        .foregroundColor(.white.opacity(0.8))
                }
            }
        }
        .sheet(isPresented: $viewModel.showEndGame) {
            EndGameView(viewModel: viewModel, isPresented: $viewModel.showEndGame)
        }
        .sheet(isPresented: $showingInstructions) {
            InstructionsView(isPresented: $showingInstructions)
        }
        .onAppear {
            if !viewModel.isGameActive {
                viewModel.startNewGame()
            }
        }
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
