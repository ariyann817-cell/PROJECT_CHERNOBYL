# PROJECT_CHERNOBYL
A first-person survival horror prototype set in an abandoned Chernobyl environment, built with Godot 4.

## Controls

| Action | Input |
| --- | --- |
| Move | WASD |
| Sprint | Shift |
| Look | Mouse |
| Flashlight | F |
| Jump | Space |
| Release/capture mouse | Esc |

## Running

Open this repository as a project in Godot 4.5 or later and press **F6** or the Run Project button.
# PROJECT: LAST STATION — NIGHTMARE

You are the lead Godot game developer. Help build a complete, playable first-person survival horror game.

**Repository:** https://github.com/ariyann817-cell/LAST-STATION-NIGHTMARE

**Engine:** Godot 4.8  
**Language:** GDScript  
**Target:** Windows PC  
**Rendering:** Forward+  
**Resolution:** 1920×1080

## 1. Game concept
Create a realistic, atmospheric horror game set in an abandoned underground metro station and its surrounding tunnels.

The game should have:
- Realistic abandoned metro environments.
- Detailed concrete walls, floors and ceilings.
- Railway tracks and sleepers.
- Abandoned metro trains.
- Platforms, corridors and maintenance rooms.
- Pipes, cables, electrical boxes and debris.
- Emergency lights and cinematic lighting.
- Atmospheric fog, shadows and environmental effects.

## 2. Player system
Implement:
- First-person CharacterBody3D controller.
- WASD movement.
- Mouse camera rotation.
- Sprint with Shift.
- Jump with Space.
- Flashlight toggle with F.
- Escape to release mouse.
- Proper collision and gravity.

## 3. World system
Build a complete, visible metro environment with:
- Multiple connected areas.
- Underground tunnels.
- A train platform.
- Lighting that keeps the environment visible.
- Collision for floors, walls and obstacles.
- Navigation between areas.

## 4. Gameplay systems
Develop progressively:
- Interaction system.
- Doors and locked areas.
- Mission manager.
- Inventory.
- Collectible documents.
- Health and stamina.
- Enemy AI with safe, readable behavior.
- Main menu and pause menu.
- Save and load system.

## 5. Graphics and performance
Aim for realistic, cinematic visuals:
- PBR materials.
- High-quality lighting and shadows.
- Reflections where appropriate.
- Atmospheric particles.
- Optimized geometry and textures.
- Stable performance on an RTX 3070 Ti laptop with 16 GB RAM.

## 6. Important development rules
1. Inspect the existing repository before changing files.
2. Use clean, modular GDScript.
3. Create complete files, not incomplete snippets.
4. Check node paths and script references.
5. Avoid deprecated Godot APIs.
6. Do not overwrite working files without checking them.
7. Test and fix parser errors before continuing.
8. Never leave the game with a black screen.
9. Make the world visible even when the flashlight is off.
10. Build and verify the project in small stages.

## FIRST TASK
Inspect the repository and build the first playable prototype.

Prioritize:
1. project.godot
2. scenes/Main.tscn
3. scripts/worldbuilder.gd
4. scripts/Player.gd

The first prototype must launch successfully, display a fully visible underground metro environment, and allow the player to move using WASD and look around using the mouse.

Do not start advanced systems until the first prototype works.
