# Magic: The Gathering Life Tracker

A native iOS app for tracking life totals and commander damage in Magic: The Gathering games, with a focus on Commander/EDH format.

## Features

### 🎮 Player Tracking
- **Support for 2-6 players** - Dynamically add or remove players during setup
- **Life total tracking** - Starting at 40 life (Commander format default)
- **Large, tappable controls** - Easy to use during gameplay with +/- buttons
- **Quick increment buttons** - +5/-5 buttons for faster adjustments
- **Color-coded player cards** - Each player gets a unique Magic color (Red, Blue, Green, White, Black, Multicolor)

### ⚔️ Commander Damage
- **Separate tracking** for commander damage from each opponent
- **Visual indicators** showing commander damage from all opponents
- **Death marker (💀)** when a player reaches 21+ commander damage from a single commander
- **Easy access** via the sword (⚔️) button on each player card

### 🎲 Game Utilities
- **Random player selector** - Each player can randomly select another player (excluding themselves)
- **Dice roller** - Built-in support for d6, d20, and d100 rolls
- **Game reset** - One-tap reset to start a new game with all values returned to default

### 📱 User Interface
- **Clean, intuitive design** optimized for gameplay
- **Large touch targets** for easy interaction
- **Responsive grid layout** that adapts to player count:
  - 1-2 players: Single column
  - 3-4 players: 2 columns
  - 5-6 players: 3 columns
- **Floating action buttons** for dice roller and reset
- **Portrait and landscape support**

## Technology Stack

- **SwiftUI** - Modern declarative UI framework
- **iOS Native** - Built specifically for iPhone
- **MVVM Architecture** - Clean separation between data models and views

## Project Structure

```
MagicLifeTracker/
├── MagicLifeTrackerApp.swift          # App entry point
├── Models/
│   ├── Player.swift                    # Player data model
│   └── GameState.swift                 # Game state management
├── Views/
│   ├── ContentView.swift               # Main game view
│   ├── PlayerCardView.swift            # Individual player card
│   ├── CommanderDamageView.swift       # Commander damage tracking
│   └── DiceRollerView.swift            # Dice rolling interface
└── Info.plist                          # App configuration
```

## Building the App

### Requirements
- Xcode 14.0 or later
- iOS 16.0 or later
- macOS Ventura or later (for development)

### Steps
1. Clone this repository
2. Open `MagicLifeTracker.xcodeproj` in Xcode
3. Select your target device or simulator
4. Press `Cmd + R` to build and run

## Usage

### Starting a Game
1. Launch the app - it starts with 4 players by default
2. Add or remove players using the buttons at the bottom (2-6 players supported)
3. Each player starts with 40 life

### During Gameplay

**Adjusting Life:**
- Tap the **+** or **-** buttons to adjust life by 1
- Use **+5** or **-5** buttons for larger adjustments

**Tracking Commander Damage:**
1. Tap the **⚔️** button on a player's card
2. Adjust damage received from each opponent
3. The app will mark 💀 when damage from a single commander reaches 21+

**Random Player Selection:**
1. Tap the **🎲** button on your player card
2. The app randomly selects one of the other players
3. Great for effects that say "choose a random opponent"

**Rolling Dice:**
1. Tap the floating dice button (bottom left)
2. Select d6, d20, or d100
3. Tap "Roll" to generate a random number

**Reset Game:**
1. Tap the floating reset button (bottom right)
2. Confirm to reset all life totals and commander damage

## Screenshots

*(Screenshots can be added here once the app is built)*

## Future Enhancements

Potential features for future versions:
- Player name customization
- History/undo functionality
- Poison counter tracking
- Game timer
- Win/loss statistics
- Dark mode support
- iPad optimization
- Apple Watch companion app

## License

MIT License - See LICENSE file for details

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## Author

Built for Magic: The Gathering players who need a reliable, easy-to-use life tracker during Commander games.

---

*Magic: The Gathering and all related properties are owned by Wizards of the Coast. This app is not affiliated with or endorsed by Wizards of the Coast.*
