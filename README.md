# Big Boggle - iOS Word Game

A native iOS implementation of the classic Big Boggle word game with a 5x5 letter grid, featuring touch-based word selection, automatic scoring, and randomly rotated letters to mimic physical dice.

## Features

### Core Gameplay
- **5x5 Letter Grid**: 25 tiles with weighted letter distribution similar to the original Boggle
- **Random Letter Rotation**: Each letter randomly rotates to 0°, 90°, 180°, or 270° to simulate physical dice
- **Touch-Based Selection**: Drag your finger across adjacent tiles to form words
- **Real-Time Validation**: Uses iOS's built-in dictionary API to validate words
- **Smart Adjacency**: 8-directional movement (horizontal, vertical, diagonal)
- **Special Tiles**: Includes double-letter tiles (Qu, Th, An)

### Game Features
- **3-Minute Timer**: Standard Boggle time limit with countdown display
- **Scoring System**:
  - 3 letters: 1 point
  - 4 letters: 2 points
  - 5 letters: 3 points
  - 6 letters: 4 points
  - 7+ letters: 5+ points (continues +1 per letter)
- **Word Tracking**: Displays all found words with point values
- **Duplicate Prevention**: Tracks submitted words to prevent resubmission
- **Haptic Feedback**: Tactile responses for valid/invalid words and tile selection

### UI/UX
- **Pause/Resume**: Pause the game at any time
- **New Game**: Generate a fresh board with new random rotations
- **Instructions**: Built-in help screen explaining all rules
- **End Game Screen**: Displays final score, word count, and all found words
- **Visual Feedback**: Color-coded responses for valid/invalid words

## Requirements

- iOS 16.0 or later
- Xcode 15.0 or later
- Swift 5.9 or later
- iPhone or iPad

## Installation

1. **Clone the Repository**
   ```bash
   git clone <repository-url>
   cd Claude_boggle
   ```

2. **Open in Xcode**
   ```bash
   open BigBoggle.xcodeproj
   ```

   Or double-click `BigBoggle.xcodeproj` in Finder

3. **Select Your Device**
   - In Xcode, select your target device from the scheme selector (top toolbar)
   - Choose a physical iPhone/iPad or iOS Simulator

4. **Build and Run**
   - Press `Cmd + R` or click the Play button
   - The app will build and launch on your selected device

## Project Structure

```
BigBoggle/
├── BigBoggleApp.swift          # App entry point
├── Models/
│   ├── TileRotation.swift      # Enum for 4 rotation angles
│   └── Tile.swift              # Tile data model
├── ViewModels/
│   └── GameViewModel.swift     # Game logic and state management
├── Views/
│   ├── ContentView.swift       # Main game screen
│   ├── TileView.swift          # Individual tile with rotation
│   ├── BoardView.swift         # 5x5 grid with gesture handling
│   ├── EndGameView.swift       # Game over screen
│   └── InstructionsView.swift  # Help/rules screen
├── Assets.xcassets/            # App icons and colors
└── Info.plist                  # App configuration
```

## How to Play

1. **Start a Game**: Tap "New Game" to generate a random board
2. **Form Words**: Drag your finger across adjacent letters
3. **Submit**: Lift your finger to submit the word
4. **Score Points**: Valid words add points based on length
5. **Beat the Clock**: Find as many words as possible in 3 minutes

### Rules
- Words must be at least 3 letters long
- Each tile can only be used once per word
- Tiles must be adjacent (8 directions)
- Only valid English dictionary words count
- Duplicate words don't count

## Technical Highlights

### Letter Rotation System
Each tile is assigned a random rotation (0°, 90°, 180°, 270°) when the board is generated:
```swift
let rotation = TileRotation.random()
let tile = Tile(letter: letter, row: row, column: col, rotation: rotation)
```

The rotation is applied visually using SwiftUI's `.rotationEffect()`:
```swift
Text(tile.letter)
    .rotationEffect(.degrees(tile.rotation.angle))
```

### Word Validation
Uses iOS's native `UITextChecker` for dictionary validation:
```swift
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
    return misspelledRange.location == NSNotFound
}
```

### Drag Gesture Detection
Converts touch coordinates to grid positions and builds word path:
```swift
DragGesture(minimumDistance: 0)
    .onChanged { value in
        viewModel.selectTile(at: value.location, in: geometry)
    }
    .onEnded { _ in
        viewModel.submitWord()
    }
```

## Customization

### Letter Distribution
Modify weights in `GameViewModel.swift`:
```swift
private let letterDistribution: [String: Int] = [
    "A": 9, "B": 2, "C": 2, "D": 4, "E": 12,
    // ... adjust as needed
    "Qu": 1, "Th": 2, "An": 1
]
```

### Timer Duration
Change the game length in `GameViewModel.swift`:
```swift
@Published var timeRemaining: Int = 180 // Change to desired seconds
```

### Scoring Rules
Adjust point values in `calculateScore()`:
```swift
func calculateScore(wordLength: Int) -> Int {
    return max(1, wordLength - 2)  // Modify formula
}
```

### Visual Styling
Colors and sizes can be adjusted in:
- `TileView.swift` - Tile appearance
- `ContentView.swift` - Overall theme
- `Assets.xcassets/AccentColor` - App accent color

## Future Enhancements

Potential features for multiplayer mode:
- [ ] Head-to-head gameplay
- [ ] Turn-based word submission
- [ ] Real-time scoring comparison
- [ ] Game Center integration
- [ ] Shared board generation
- [ ] Challenge mode

## Troubleshooting

### Build Errors
- Ensure you're using Xcode 15+ with iOS 16.0+ deployment target
- Clean build folder: `Product > Clean Build Folder` (Cmd + Shift + K)
- Delete derived data: `~/Library/Developer/Xcode/DerivedData`

### Dictionary Not Working
- The app uses iOS's built-in dictionary, which requires an active system language
- Check device language settings
- Some words may not be recognized if they're very uncommon

### Performance Issues
- Test on a physical device for best performance
- Simulator may exhibit slower gesture recognition
- Ensure iOS version is 16.0 or later

## License

MIT License - Feel free to use and modify for your own projects.

## Credits

Created with Claude Code
Based on the classic Boggle word game by Hasbro

---

**Enjoy playing Big Boggle!** 🎲📝
