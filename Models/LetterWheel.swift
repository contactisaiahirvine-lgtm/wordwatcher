//
//  LetterWheel.swift
//  WordWatcher
//
//  Model for managing individual letter wheels
//

import Foundation

class LetterWheel: ObservableObject {
    @Published var letters: [String]
    @Published var currentIndex: Double = 0

    let scrollSpeed: Double
    let id: UUID = UUID()

    init(letters: [String] = [], scrollSpeed: Double = 1.0) {
        // If no letters provided, use all uppercase letters
        if letters.isEmpty {
            self.letters = (0..<26).map { String(UnicodeScalar(65 + $0)!) }
        } else {
            self.letters = letters
        }
        self.scrollSpeed = scrollSpeed
    }

    /// Get the currently visible letter (the one in the center)
    var currentLetter: String {
        let index = Int(currentIndex.rounded()) % letters.count
        return letters[index >= 0 ? index : index + letters.count]
    }

    /// Get the letter at a specific offset from current position
    func letter(at offset: Int) -> String {
        let totalOffset = Int(currentIndex.rounded()) + offset
        let index = totalOffset % letters.count
        return letters[index >= 0 ? index : index + letters.count]
    }

    /// Advance the wheel by one step
    func advance(by amount: Double) {
        currentIndex += amount * scrollSpeed
        // Keep index within reasonable bounds to avoid overflow
        if currentIndex > Double(letters.count * 1000) {
            currentIndex = currentIndex.truncatingRemainder(dividingBy: Double(letters.count))
        }
    }

    /// Set the wheel to display a specific letter
    func setToLetter(_ letter: String) {
        if let index = letters.firstIndex(of: letter) {
            currentIndex = Double(index)
        }
    }
}
