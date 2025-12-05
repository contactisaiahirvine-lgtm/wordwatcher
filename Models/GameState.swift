//
//  GameState.swift
//  WordWatcher
//
//  Game state management and logic
//

import SwiftUI
import Combine

class GameState: ObservableObject {
    @Published var wheels: [LetterWheel] = []
    @Published var targetWord: String = ""
    @Published var score: Int = 0
    @Published var round: Int = 1
    @Published var gameStarted: Bool = false
    @Published var feedbackMessage: String? = nil
    @Published var lastAttemptCorrect: Bool = false

    private var timer: Timer?
    private var feedbackTimer: Timer?

    // Word lists by length
    private let wordLists: [Int: [String]] = [
        3: ["CAT", "DOG", "RAT", "BAT", "HAT", "SUN", "RUN", "FUN", "CAR", "BAR",
            "JAR", "PAW", "SAW", "LAW", "PIG", "BIG", "DIG", "FIG", "FOX", "BOX"],
        4: ["BEAR", "DEER", "BIRD", "FISH", "WOLF", "LION", "FROG", "DUCK", "GOAT", "CRAB",
            "STAR", "MOON", "TREE", "ROCK", "WAVE", "WIND", "FIRE", "RAIN", "SNOW", "CLOUD"],
        5: ["APPLE", "GRAPE", "LEMON", "PEACH", "BERRY", "MELON", "MANGO", "TIGER", "EAGLE", "SHARK",
            "WHALE", "HORSE", "SNAKE", "ZEBRA", "PANDA", "MOUSE", "RAVEN", "CORAL", "PEARL", "OCEAN"],
        6: ["DRAGON", "CASTLE", "KNIGHT", "WIZARD", "FOREST", "ISLAND", "PIRATE", "ROCKET", "PLANET", "GALAXY",
            "PURPLE", "YELLOW", "ORANGE", "SILVER", "GOLDEN", "BRONZE", "MARBLE", "CRYSTAL"],
        7: ["RAINBOW", "UNICORN", "PHOENIX", "MERMAID", "DOLPHIN", "GIRAFFE", "PENGUIN", "EMERALD", "DIAMOND", "SAPPHIRE"]
    ]

    init() {}

    /// Start the game
    func startGame() {
        round = 1
        score = 0
        startNewRound()
    }

    /// Start a new round with a new target word
    func startNewRound() {
        // Stop any existing timer
        timer?.invalidate()

        // Choose word length based on round (progressively harder)
        let wordLength = min(3 + (round - 1) / 3, 7)

        // Get a random word of the chosen length
        if let words = wordLists[wordLength], !words.isEmpty {
            targetWord = words.randomElement() ?? "CAT"
        } else {
            targetWord = "CAT"
        }

        // Create wheels for each letter in the target word
        wheels = targetWord.map { letter in
            let wheel = LetterWheel(scrollSpeed: Double.random(in: 0.8...1.2))
            return wheel
        }

        gameStarted = true

        // Start the animation timer
        startWheelAnimation()
    }

    /// Start animating the wheels
    private func startWheelAnimation() {
        timer = Timer.scheduledTimer(withTimeInterval: 0.016, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            for wheel in self.wheels {
                wheel.advance(by: 0.05)
            }
        }
    }

    /// Handle tap gesture - check if letters match
    func handleTap() {
        guard gameStarted else { return }

        let currentWord = wheels.map { $0.currentLetter }.joined()

        if currentWord == targetWord {
            // Correct match!
            lastAttemptCorrect = true
            feedbackMessage = "Perfect! +100 points"
            score += 100

            // Bonus points for speed/round
            let bonus = max(10, 50 - (round * 5))
            score += bonus

            // Stop the wheels temporarily
            timer?.invalidate()
            gameStarted = false

            // Show feedback then start next round
            showFeedback(duration: 1.5) { [weak self] in
                self?.round += 1
                self?.startNewRound()
            }
        } else {
            // Incorrect match
            lastAttemptCorrect = false
            feedbackMessage = "Not quite! Try again"
            score = max(0, score - 10) // Lose 10 points but don't go below 0

            // Show feedback briefly
            showFeedback(duration: 1.0)
        }
    }

    /// Show feedback message temporarily
    private func showFeedback(duration: TimeInterval, completion: (() -> Void)? = nil) {
        // Cancel any existing feedback timer
        feedbackTimer?.invalidate()

        // Show feedback with animation
        withAnimation(.spring()) {
            // feedbackMessage is already set
        }

        // Hide feedback after duration
        feedbackTimer = Timer.scheduledTimer(withTimeInterval: duration, repeats: false) { [weak self] _ in
            withAnimation(.easeOut) {
                self?.feedbackMessage = nil
            }
            completion?()
        }
    }

    /// Get current word being displayed
    func getCurrentWord() -> String {
        wheels.map { $0.currentLetter }.joined()
    }

    deinit {
        timer?.invalidate()
        feedbackTimer?.invalidate()
    }
}
