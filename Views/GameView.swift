//
//  GameView.swift
//  WordWatcher
//
//  Main game view with letter wheels and game logic
//

import SwiftUI

struct GameView: View {
    @StateObject private var gameState = GameState()

    var body: some View {
        ZStack {
            // Background gradient
            LinearGradient(
                gradient: Gradient(colors: [
                    Color(red: 0.1, green: 0.2, blue: 0.45),
                    Color(red: 0.2, green: 0.3, blue: 0.6)
                ]),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 40) {
                // Header with score
                HStack {
                    Text("Score: \(gameState.score)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Spacer()

                    Text("Round \(gameState.round)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding(.horizontal, 30)
                .padding(.top, 20)

                Spacer()

                // Target word display
                VStack(spacing: 12) {
                    Text("Find this word:")
                        .font(.headline)
                        .foregroundColor(.white.opacity(0.8))

                    Text(gameState.targetWord.uppercased())
                        .font(.system(size: 48, weight: .heavy, design: .rounded))
                        .foregroundColor(.white)
                        .padding(.horizontal, 30)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 16)
                                .fill(Color.white.opacity(0.15))
                        )
                }

                Spacer()

                // Letter wheels
                HStack(spacing: 20) {
                    ForEach(gameState.wheels.indices, id: \.self) { index in
                        LetterCardView(wheel: gameState.wheels[index])
                    }
                }
                .padding()

                Spacer()

                // Tap instruction
                Text("TAP when the letters match!")
                    .font(.title3)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 12)
                    .background(
                        Capsule()
                            .fill(Color.white.opacity(0.2))
                    )
                    .opacity(gameState.gameStarted ? 1 : 0.5)

                Spacer()

                // Feedback message
                if let feedback = gameState.feedbackMessage {
                    Text(feedback)
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(gameState.lastAttemptCorrect ? .green : .red)
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 12)
                                .fill(Color.white.opacity(0.9))
                        )
                        .transition(.scale.combined(with: .opacity))
                }

                Spacer()
            }
            .onTapGesture {
                gameState.handleTap()
            }
        }
        .onAppear {
            gameState.startGame()
        }
    }
}

#Preview {
    GameView()
}
