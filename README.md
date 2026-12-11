Cube Shooter

A 3D wave-survival first-person shooter built with the Godot Engine and GDScript.


📖 About The Project

Cube Shooter is a browser-based 3D first-person shooter where the player must survive endless waves of enemies. As time passes, the difficulty increases, spawning more enemies that move faster. The goal is to survive as long as possible and get the highest score.

This project started as a learning journey into 3D game development and has now evolved into a fully playable, published web game.
🎮 Play the Game

You can play Cube Shooter directly in your browser right now:
https://fahimshahriarhaider.itch.io/cube-shooter-web
🕹️ Controls

    W, A, S, D - Move around

    Mouse - Look around

    Left Click - Shoot

    Shift - Sprint

    Spacebar - Jump

    Escape - Free the mouse cursor

✨ Current Features

    Realistic 3D Weapon: A fully modeled pistol with gloved hands, custom muzzle flash, and recoil.

    Smart Enemy AI: Enemies use Navigation Agents to pathfind around obstacles and hunt the player.

    Solid Physics Arena: Fully enclosed arena with boundary walls and cover crates (no falling through the floor!).

    Dynamic Combat: Camera shake, red damage flashes, and hit markers for satisfying feedback.

    Audio System: Background music, spatial gunshots, enemy explosions, and UI clicks.

    Difficulty Scaling: Enemies spawn faster and move quicker as your score increases.

    Full UI & Persistence: Main menu, HUD, Game Over screen, and a persistent high-score system.

🗺️ Roadmap (Future Updates)

    □

    Add new enemy types (e.g., fast runners, tanks)
    □

    Multiple weapon slots (shotgun, rifle)
    □

    A larger map with more environmental cover
    □

    Mobile touch controls for Android/iOS
    □

    Optimization for low-end web browsers (reducing draw calls & shadows)

🛠️ Built With

    Godot Engine 4.x - The game engine.

    GDScript - The programming language used.

⚡ Web Export Optimization Note

When exporting for the web, this project uses Thread Support to improve performance on itch.io, which relies on SharedArrayBuffer. For maximum compatibility on all browsers (especially mobile), you can export a single-threaded version, though it may have lower performance. Additionally, disabling real-time shadows in the DirectionalLight3D is a recommended tweak for smoother browser gameplay.
👨‍💻 Author

Fahim Shahriar Haider

    GitHub: @fahimshahriarhaider

    itch.io: fahimshahriarhaider.itch.io
