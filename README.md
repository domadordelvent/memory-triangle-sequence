# Memory Triangle Sequence

**v1.0.0 · Godot 4.7.2 · GDScript · MIT**

Memorize a color sequence, solve an addition problem and recognize the sequence among four alternatives. A three-stage indicator tracks each round.

| Start screen | Exercise |
| --- | --- |
| ![Memory Triangle Sequence start screen](screenshots/cover.png) | ![Memory Triangle Sequence exercise](screenshots/exercise.png) |

This exercise is part of a modular cognitive training platform. It runs independently and integrates with [Cognitive Games for Odoo 18](https://github.com/domadordelvent/odoo-cognitive-games). It is not a clinical diagnostic instrument. No claim of clinical efficacy is made.

## From game to dashboard

[![Watch Memory Triangle Sequence in Odoo 18](screenshots/demo/video.jpg)](https://youtu.be/lo0ndVmY0g4)

[Watch the 90-second demo in Catalan](https://youtu.be/lo0ndVmY0g4) · [Browse CognitiveWorks on itch.io](https://cognitiveworks.itch.io/)

Jump to [gameplay](https://youtu.be/lo0ndVmY0g4?t=10), [the saved session](https://youtu.be/lo0ndVmY0g4?t=34) or [the dashboard](https://youtu.be/lo0ndVmY0g4?t=48). The charts combine one automated session with twelve simulated sessions.

YouTube playlists · [CognitiveWorks](https://www.youtube.com/playlist?list=PLc4yaqq65_3g) · [Odoo](https://www.youtube.com/playlist?list=PLzQDHTPYipKF5iB32uhhaXOV7qjtFhtnQ) · [Godot](https://www.youtube.com/playlist?list=PLzQDHTPYipKGFLocjSwXRxe2s8ls8jiAL)

## Quick start

Import `project.godot` in Godot 4.7.2 and press **F5**. For a fresh checkout from a terminal, run the following commands in the repository root.

```sh
godot --headless --editor --import
godot --path .
```

## Odoo integration

Open **Cognitive Games → Play** in [18.0.8.0.0](https://github.com/domadordelvent/odoo-cognitive-games/releases/tag/18.0.8.0.0). The bundled Web export queues completed sessions for the signed-in user. **Results** retains the original JSON and **Statistics** supports longitudinal review. Retries reuse the session ID to prevent duplicates.

| Exercise | Saved session |
| --- | --- |
| [![Memory Triangle Sequence · Exercise](screenshots/demo/play.jpg)](screenshots/demo/play.jpg) | [![Memory Triangle Sequence · Saved session](screenshots/demo/results.jpg)](screenshots/demo/results.jpg) |
| **Performance dashboard** | **Daily accuracy** |
| [![Memory Triangle Sequence · Performance dashboard](screenshots/demo/dashboard.jpg)](screenshots/demo/dashboard.jpg) | [![Memory Triangle Sequence · Daily accuracy](screenshots/demo/accuracy.jpg)](screenshots/demo/accuracy.jpg) |

[Original integration screenshot](screenshots/odoo.png)

Desktop sessions are written to `user://cognitive-results/memory-triangle-sequence/`. Set `COGNITIVE_RESULTS_DIR` to change the parent directory.

## Main Features

- Randomized triangle sequences using yellow, blue, and red, drawn directly in Godot.
- Progressive difficulty: start with 2 triangles displayed for 3 seconds. Every 3 consecutive correct recalls adds one triangle and reduces display time by 0.1 seconds, down to a 0.5-second minimum.
- Automatic rounds: the result stays visible for 2 seconds before the next round starts.
- Simple scoring: earn 10 points per correct recall. A mistake resets the success streak while keeping the score and difficulty.
- A persistent **Top 3 High Scores** leaderboard with player names.
- Short synthesized sounds for correct and wrong answers, with **Mute/Unmute** on both screens.
- A resizable interface using Godot's Compatibility renderer.

## Installation and Running

### Requirements

- Godot 4, standard edition. The project has been tested with **Godot 4.7.2**.
- Git to clone the repository, or download and extract the ZIP from GitHub.
- No external assets, plugins, or audio libraries are required.

### Open in the Godot Editor

1. Clone the repository:

   ```sh
   git clone https://github.com/domadordelvent/memory-triangle-sequence.git
   cd memory-triangle-sequence
   ```

2. Open the Godot Project Manager, choose **Import**, and select `project.godot`.
3. Open the imported project and press **F5** to play.

If Godot is available as `godot` on your PATH, you can also open the editor from the project folder:

```sh
godot --path . --editor
```

To run the game directly:

```sh
godot --path .
```

Use the path to your Godot executable if its command has a different name on your system.

## How to Play

1. Click **Start Game** and memorize the triangle sequence from left to right.
2. Answer the addition question. Press **Enter** or click **Check Answer**; incorrect answers can be retried without a penalty.
3. Select the original sequence from four choices.
4. Compare the result with the original sequence. The next round starts automatically after 2 seconds.
5. Click **Finish Game** from either screen to end the session and return to the main screen.

The current difficulty is shown on both game screens. Every 3 consecutive successful recalls raises the difficulty; a failed recall resets only the streak. Longer sequences reuse the same three colors. A new game restores 2 triangles, the initial 3-second display time, and a score of zero.

Use **Mute/Unmute** in the top-right corner to control feedback sounds. Muting stops the current effect immediately and remains in effect across scenes and games during the current launch. Sounds are generated programmatically, and rapid inputs do not stack effects.

## Top 3 High Scores

A qualifying score at **Finish Game** opens a name-entry dialog. Choose **Save Score** to record it or **Skip** to continue without saving. Blank names become `Player`; names are limited to 24 characters. Each game can be submitted only once.

Positive scores qualify while fewer than three entries exist, or when they exceed the current third-place score. The leaderboard is sorted from highest to lowest. Ties keep their submission order, with earlier entries first; a new score tied with third place does not replace an entry on a full board.

Scores persist between launches in this project's `user://high_scores.cfg`. In the editor, use **Project → Open User Data Folder** to find the file. Save failures keep the name dialog open so you can retry.

## Verification

Run from the project folder:

```sh
godot --headless --path . --editor --quit
godot --headless --path . --script tests/prototype.gd
godot --headless --path . --script tests/difficulty.gd
godot --headless --path . --script tests/audio.gd
godot --headless --path . --script tests/high_scores.gd
```

These checks cover gameplay, automatic transitions, duplicate-input protection, difficulty progression and timing limits, feedback playback and muting, responsive layouts, and leaderboard ranking and persistence across a fresh Godot process. Tests avoid overwriting player high scores. Headless audio tests use Godot's dummy driver; run the game normally to hear the effects.

## License

The game is released under the [MIT License](LICENSE). DejaVu Sans retains its [font license](presentation/LICENSE.txt). See the [Godot license and third-party notices](https://godotengine.org/license/).
