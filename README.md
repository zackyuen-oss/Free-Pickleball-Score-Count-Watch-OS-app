# Free Pickleball Score Count (SwiftUI)

A minimal, single-file SwiftUI pickleball scorekeeper with built-in voice announcements using `AVFoundation`. Designed for quick, distraction-free scorekeeping on the court.

## Features

- **Standard Doubles Scoring:** Tracks side-out scoring (`Server Score – Receiver Score – Server #`), starting at `0-0-2` and automatically rotating servers (`1` / `2`) on faults.
- **Spoken Score Announcements:** Uses `AVSpeechSynthesizer` (`en-US`) to call out the score after every point, fault, undo, game win, or reset.
- **Automatic Win Detection:** Detects when a team reaches **11+ points and leads by at least 2**, locks the scoring buttons, and announces the winner.
- **Simple Two-Button UI:** Large, easy-to-tap **Score** (green) and **Miss** (orange) buttons.
- **Undo & Instant Reset:** Full undo history stack (`Undo`) to revert mistakes and a `New` button to reset the match immediately.

## How to Run in Xcode

1. Open **Xcode** and create a new **SwiftUI** project (iOS or watchOS app target).
2. Open the default `ContentView.swift` file.
3. Replace its contents with [`ContentView.swift`](ContentView.swift) from this repository.
4. Build and run on a simulator or physical device (turn off silent mode or connect earbuds to hear the spoken score).

## Scoring Logic Overview

- **Score (`pointWon`):** Increments the serving team's score by 1, checks for a win condition (`>= 11` and lead `>= 2`), and speaks the updated score.
- **Miss (`faultMade`):** Advances from Server 1 to Server 2, or triggers a side-out to the opposing team's Server 1, then speaks the updated score.
- **Undo (`undo`):** Pops the previous `GameState` from the `history` array and announces the restored score.
- **New (`reset`):** Clears history, resets `GameState` to `0-0-2`, and announces `"New game."`

## License

Free to read, copy, run, and modify for personal or community projects.
