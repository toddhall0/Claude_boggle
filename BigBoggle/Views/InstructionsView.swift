//
//  InstructionsView.swift
//  BigBoggle
//
//  Created by Claude on 10/20/2025.
//

import SwiftUI

struct InstructionsView: View {
    @Binding var isPresented: Bool

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("How to Play")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.bottom)

                    InstructionSection(
                        icon: "hand.draw",
                        title: "Form Words",
                        description: "Drag your finger across adjacent letters to form words. You can move horizontally, vertically, or diagonally."
                    )

                    InstructionSection(
                        icon: "arrow.clockwise",
                        title: "Letter Rotation",
                        description: "Letters are randomly rotated to mimic physical dice, but this is just visual - all letters work the same!"
                    )

                    InstructionSection(
                        icon: "checkmark.circle",
                        title: "Valid Words",
                        description: "Words must be at least 3 letters long and be real English words. Each tile can only be used once per word."
                    )

                    InstructionSection(
                        icon: "star",
                        title: "Scoring",
                        description: """
                        • 3 letters: 1 point
                        • 4 letters: 2 points
                        • 5 letters: 3 points
                        • 6 letters: 4 points
                        • 7+ letters: 5+ points
                        """
                    )

                    InstructionSection(
                        icon: "clock",
                        title: "Time Limit",
                        description: "You have 3 minutes to find as many words as possible. The game ends when time runs out."
                    )

                    InstructionSection(
                        icon: "exclamationmark.triangle",
                        title: "Special Tiles",
                        description: "Some tiles contain two letters (Qu, Th, An) that count as a single unit when forming words."
                    )
                }
                .padding()
            }
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        isPresented = false
                    }
                }
            }
        }
    }
}

struct InstructionSection: View {
    let icon: String
    let title: String
    let description: String

    var body: some View {
        HStack(alignment: .top, spacing: 15) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
                .frame(width: 30)

            VStack(alignment: .leading, spacing: 5) {
                Text(title)
                    .font(.headline)
                Text(description)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
    }
}
