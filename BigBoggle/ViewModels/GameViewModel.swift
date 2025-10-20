//
//  GameViewModel.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import Foundation
import SwiftUI
import Combine

class GameViewModel: ObservableObject {
    @Published var board: [[Tile]] = []
    @Published var currentWord: [Tile] = []
    @Published var foundWords: Set<String> = []
    @Published var score: Int = 0
    @Published var timeRemaining: Int = 180 // 3 minutes in seconds
    @Published var isGameActive: Bool = false
    @Published var isPaused: Bool = false
    @Published var showEndGame: Bool = false

    private var timer: AnyCancellable?
    private let boardSize = 5

    // Letter distribution weights for Boggle (approximated)
    private let letterDistribution: [String: Int] = [
        "A": 9, "B": 2, "C": 2, "D": 4, "E": 12, "F": 2,
        "G": 3, "H": 2, "I": 9, "J": 1, "K": 1, "L": 4,
        "M": 2, "N": 6, "O": 8, "P": 2, "Q": 1, "R": 6,
        "S": 4, "T": 6, "U": 4, "V": 2, "W": 2, "X": 1,
        "Y": 2, "Z": 1,
        "Qu": 1, "Th": 2, "An": 1  // Special double-letter tiles
    ]

    init() {
        generateNewBoard()
    }

    // MARK: - Board Generation

    func generateNewBoard() {
        var newBoard: [[Tile]] = []
        for row in 0..<boardSize {
            var rowTiles: [Tile] = []
            for col in 0..<boardSize {
                let letter = getRandomLetter()
                let rotation = TileRotation.random()
                let tile = Tile(letter: letter, row: row, column: col, rotation: rotation)
                rowTiles.append(tile)
            }
            newBoard.append(rowTiles)
        }
        board = newBoard
    }

    private func getRandomLetter() -> String {
        // Create weighted array
        var weightedLetters: [String] = []
        for (letter, weight) in letterDistribution {
            for _ in 0..<weight {
                weightedLetters.append(letter)
            }
        }
        return weightedLetters.randomElement() ?? "E"
    }

    // MARK: - Game Control

    func startNewGame() {
        generateNewBoard()
        currentWord = []
        foundWords = []
        score = 0
        timeRemaining = 180
        isGameActive = true
        isPaused = false
        showEndGame = false
        startTimer()
    }

    func pauseGame() {
        isPaused = true
        stopTimer()
    }

    func resumeGame() {
        isPaused = false
        startTimer()
    }

    func endGame() {
        isGameActive = false
        showEndGame = true
        stopTimer()
    }

    private func startTimer() {
        timer = Timer.publish(every: 1, on: .main, in: .common)
            .autoconnect()
            .sink { [weak self] _ in
                guard let self = self else { return }
                if self.timeRemaining > 0 {
                    self.timeRemaining -= 1
                } else {
                    self.endGame()
                }
            }
    }

    private func stopTimer() {
        timer?.cancel()
        timer = nil
    }

    // MARK: - Word Selection

    func selectTile(at position: CGPoint, in geometry: GeometryProxy) {
        guard isGameActive && !isPaused else { return }

        // Calculate tile size and position
        let tileSize: CGFloat = 60
        let spacing: CGFloat = 8
        let totalWidth = CGFloat(boardSize) * tileSize + CGFloat(boardSize - 1) * spacing
        let startX = (geometry.size.width - totalWidth) / 2

        // Calculate which tile was tapped
        let relativeX = position.x - startX
        let relativeY = position.y - 100 // Offset for header

        let col = Int(relativeX / (tileSize + spacing))
        let row = Int(relativeY / (tileSize + spacing))

        // Validate bounds
        guard row >= 0 && row < boardSize && col >= 0 && col < boardSize else {
            return
        }

        let tile = board[row][col]

        // Check if this is the first tile or adjacent to the last tile
        if currentWord.isEmpty {
            addTileToWord(tile)
        } else if let lastTile = currentWord.last {
            // Check if already in current word
            if currentWord.contains(tile) {
                return
            }
            // Check adjacency
            if isAdjacent(from: lastTile, to: tile) {
                addTileToWord(tile)
            }
        }
    }

    func clearSelection() {
        currentWord = []
        updateBoardSelection()
    }

    private func addTileToWord(_ tile: Tile) {
        currentWord.append(tile)
        updateBoardSelection()
        // Haptic feedback
        let generator = UIImpactFeedbackGenerator(style: .light)
        generator.impactOccurred()
    }

    private func updateBoardSelection() {
        for row in 0..<boardSize {
            for col in 0..<boardSize {
                let tile = board[row][col]
                board[row][col] = Tile(
                    letter: tile.letter,
                    row: tile.row,
                    column: tile.column,
                    rotation: tile.rotation,
                    isSelected: currentWord.contains(tile)
                )
            }
        }
    }

    // MARK: - Adjacency Check

    func isAdjacent(from: Tile, to: Tile) -> Bool {
        let rowDiff = abs(from.row - to.row)
        let colDiff = abs(from.column - to.column)
        return rowDiff <= 1 && colDiff <= 1 && !(rowDiff == 0 && colDiff == 0)
    }

    // MARK: - Word Submission

    func submitWord() {
        guard currentWord.count >= 3 else {
            clearSelection()
            return
        }

        let word = currentWord.map { $0.letter }.joined().uppercased()

        // Check if already found
        if foundWords.contains(word) {
            // Show feedback for duplicate
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.warning)
            clearSelection()
            return
        }

        // Validate word using iOS dictionary
        if isValidWord(word) {
            // Valid word!
            foundWords.insert(word)
            let points = calculateScore(wordLength: word.count)
            score += points

            // Success haptic
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.success)

            clearSelection()
        } else {
            // Invalid word
            let generator = UINotificationFeedbackGenerator()
            generator.notificationOccurred(.error)
            clearSelection()
        }
    }

    // MARK: - Word Validation

    func isValidWord(_ word: String) -> Bool {
        let checker = UITextChecker()
        let range = NSRange(location: 0, length: word.utf16.count)
        let misspelledRange = checker.rangeOfMisspelledWord(
            in: word.lowercased(),
            range: range,
            startingAt: 0,
            wrap: false,
            language: "en"
        )

        // If misspelledRange.location is NSNotFound, the word is valid
        return misspelledRange.location == NSNotFound
    }

    // MARK: - Scoring

    func calculateScore(wordLength: Int) -> Int {
        // 3 letters: 1 point
        // 4 letters: 2 points
        // 5 letters: 3 points
        // 6 letters: 4 points
        // 7+ letters: 5+ points
        return max(1, wordLength - 2)
    }

    // MARK: - Computed Properties

    var currentWordString: String {
        return currentWord.map { $0.letter }.joined()
    }

    var formattedTime: String {
        let minutes = timeRemaining / 60
        let seconds = timeRemaining % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }

    var foundWordsList: [String] {
        return foundWords.sorted()
    }
}
