//
//  LetterCardView.swift
//  WordWatcher
//
//  View component for a single scrolling letter wheel
//

import SwiftUI

struct LetterCardView: View {
    @ObservedObject var wheel: LetterWheel

    let cardWidth: CGFloat = 80
    let cardHeight: CGFloat = 100
    let letterHeight: CGFloat = 60

    var body: some View {
        ZStack {
            // Card background
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.white)
                .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 4)
                .frame(width: cardWidth, height: cardHeight)

            // Clipping mask for letters
            RoundedRectangle(cornerRadius: 12)
                .frame(width: cardWidth, height: cardHeight)
                .overlay(
                    GeometryReader { geometry in
                        Canvas { context, size in
                            // Draw multiple letters to create scrolling effect
                            let visibleLetters = 5
                            let centerOffset = Double(visibleLetters / 2)

                            for i in -visibleLetters...visibleLetters {
                                let letter = wheel.letter(at: i)
                                let offset = Double(i) - (wheel.currentIndex - wheel.currentIndex.rounded())
                                let yPosition = size.height / 2 + CGFloat(offset) * letterHeight

                                // Calculate opacity based on distance from center
                                let distanceFromCenter = abs(offset)
                                let opacity = max(0, 1 - distanceFromCenter * 0.5)

                                // Calculate scale based on distance from center
                                let scale = max(0.6, 1 - distanceFromCenter * 0.2)

                                if opacity > 0 {
                                    var textContext = context
                                    textContext.opacity = opacity

                                    let text = Text(letter)
                                        .font(.system(size: 40 * scale, weight: .bold, design: .rounded))
                                        .foregroundColor(.black)

                                    let resolvedText = textContext.resolve(text)
                                    let textSize = resolvedText.measure(in: size)

                                    let position = CGPoint(
                                        x: size.width / 2,
                                        y: yPosition
                                    )

                                    textContext.draw(resolvedText, at: position, anchor: .center)
                                }
                            }
                        }
                    }
                )
                .clipped()

            // Top and bottom fade gradients
            VStack(spacing: 0) {
                LinearGradient(
                    gradient: Gradient(colors: [.white.opacity(0.8), .clear]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 20)

                Spacer()

                LinearGradient(
                    gradient: Gradient(colors: [.clear, .white.opacity(0.8)]),
                    startPoint: .top,
                    endPoint: .bottom
                )
                .frame(height: 20)
            }
            .frame(width: cardWidth, height: cardHeight)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .allowsHitTesting(false)
        }
    }
}

#Preview {
    LetterCardView(wheel: LetterWheel())
}
