//
//  ConntrolPanel.swift
//  MatchGame
//
//  Created by Ricky Bryce on 3/4/26.
//

import SwiftUI

struct ControlPanel: View {
    @ObservedObject var gameViewModel: CardGameViewModel

    var body: some View {
        VStack(spacing: 10) {
            HStack {
                Text("Score: \(gameViewModel.score)")
                    .font(.headline)

                Spacer()

                Text("Moves: \(gameViewModel.moves)")
                    .font(.headline)
            }

            HStack {
                Spacer()

                Button("New Game") {
                    withAnimation(.spring()) {
                        gameViewModel.startNewGame()
                    }
                }

                Spacer()

                Button("Shuffle") {
                    withAnimation(.easeInOut(duration: 0.15)) {
                        gameViewModel.shuffleCards()
                    }
                }

                Spacer()
            }

            if gameViewModel.gameOver {
                Text("Game Over!")
                    .font(.title)
                    .foregroundStyle(.green)
            }
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .shadow(radius: 5)
        .padding(.horizontal)
        .padding(.bottom, 10)
    }
}
