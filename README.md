# Nico Nico Park

A simple 2D platformer game built with Godot 4.

## Controls

* Move Left: A or Left Arrow
* Move Right: D or Right Arrow
* Jump: Space, W, or Up Arrow
* Double Jump: Press Jump in mid-air
* Pause: Escape or P

## Project Structure

* main_menu.tscn: Title and start screen.
* level1.tscn to level5.tscn: 5 distinct levels of increasing difficulty.
* win_scene.tscn: Win screen with final score.
* player.gd: Rigidbody2D based player character physics and controls.
* enemy.gd: Rigidbody2D based patrolling enemy.
* coin.gd: Collectible coins.
* finish.gd: Level exit portal/flag.
* pause_menu.gd: Pause overlay.
* audio_manager.gd: Sound and music manager.

## How to Run

1. Open Godot Engine 4.
2. Import project.godot.
3. Run the project.
