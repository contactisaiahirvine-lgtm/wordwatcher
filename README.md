# Word Watcher - iOS Letter Wheel Game

An engaging iOS game where players tap the screen when scrolling letters align to form the target word.

## Game Overview

Word Watcher is a fast-paced word recognition game featuring:
- **Scrolling letter wheels** that create a slot-machine-like effect
- **Progressive difficulty** with longer words in later rounds
- **Score system** with bonuses for quick matches
- **Smooth animations** and visual feedback

## How to Play

1. At the start of each round, you'll see a target word at the top of the screen
2. Watch the letter cards in the middle - they're constantly scrolling with different letters
3. **Tap the screen** when the visible letters line up to spell the target word
4. Score points for correct matches and advance to the next round
5. Words get progressively longer and more challenging

## Project Structure

```
WordWatcher/
├── WordWatcherApp.swift          # Main app entry point
├── Models/
│   ├── LetterWheel.swift         # Letter wheel logic and state
│   └── GameState.swift           # Game state management
└── Views/
    ├── GameView.swift            # Main game view
    └── LetterCardView.swift      # Individual letter card component
```

## Setup Instructions

### Prerequisites
- macOS with Xcode 15.0 or later
- iOS 17.0+ deployment target

### Creating the Xcode Project

1. **Open Xcode** and create a new project:
   - Choose "iOS" → "App"
   - Product Name: `WordWatcher`
   - Interface: SwiftUI
   - Language: Swift

2. **Add the source files** to your project:
   - Delete the default `ContentView.swift` file
   - Replace `WordWatcherApp.swift` with the one from this repository
   - Create "Models" and "Views" groups in Xcode
   - Add each `.swift` file to the appropriate group

3. **Configure the project**:
   - Set deployment target to iOS 17.0+
   - Ensure the app uses SwiftUI lifecycle

4. **Build and Run**:
   - Select an iOS simulator or device
   - Press Cmd+R to build and run

### Alternative: Using Swift Package

You can also add these files to an existing SwiftUI project by:
1. Copying all `.swift` files to your project directory
2. Adding them to your Xcode project
3. Updating your main App struct to use `GameView()` as the root view

## Game Features

### Letter Wheels
- Each letter position scrolls independently
- Smooth scrolling animation with fade effects
- Variable scroll speeds for added challenge
- Clean card design with shadows

### Scoring System
- **+100 points** for each correct match
- **Bonus points** for early rounds (faster scoring)
- **-10 points** for incorrect attempts (minimum 0)

### Difficulty Progression
- **Rounds 1-3**: 3-letter words (CAT, DOG, etc.)
- **Rounds 4-6**: 4-letter words (BEAR, MOON, etc.)
- **Rounds 7-9**: 5-letter words (APPLE, TIGER, etc.)
- **Rounds 10-12**: 6-letter words (CASTLE, FOREST, etc.)
- **Rounds 13+**: 7-letter words (RAINBOW, UNICORN, etc.)

## Technical Details

### Architecture
- **SwiftUI** for declarative UI
- **Combine** framework for reactive state management
- **Canvas API** for custom drawing and animations
- **Timer** for smooth 60fps animations

### Key Components

**LetterWheel (Models/LetterWheel.swift:1)**
- Manages individual wheel state and rotation
- Handles letter cycling and position tracking

**GameState (Models/GameState.swift:1)**
- Central game logic and state management
- Word selection and validation
- Score tracking and round progression

**LetterCardView (Views/LetterCardView.swift:1)**
- Renders individual scrolling letter cards
- Implements fade and scale effects
- Canvas-based drawing for smooth animation

**GameView (Views/GameView.swift:1)**
- Main game interface
- Handles user tap input
- Displays score, round, and feedback

## Customization

### Adding More Words
Edit `GameState.swift` and add words to the `wordLists` dictionary:

```swift
private let wordLists: [Int: [String]] = [
    3: ["CAT", "DOG", "YOUR_WORD"],
    // Add more words...
]
```

### Adjusting Difficulty
Modify scroll speeds in `GameState.swift:72`:
```swift
let wheel = LetterWheel(scrollSpeed: Double.random(in: 0.8...1.2))
// Increase range for more difficulty
```

### Changing Visual Style
Update colors and sizes in `LetterCardView.swift` and `GameView.swift`:
- Card dimensions: `LetterCardView.swift:16-18`
- Background gradient: `GameView.swift:25-30`
- Font sizes: Throughout view files

## Future Enhancements

Potential features to add:
- Sound effects for matches and misses
- Haptic feedback on tap
- High score persistence
- Multiple difficulty modes
- Multiplayer support
- Custom word lists
- Achievement system
- Different animation styles

## License

This project is provided as-is for educational and entertainment purposes.

## Support

For issues or questions, please open an issue in the repository.

---

**Enjoy playing Word Watcher!** 🎮✨
