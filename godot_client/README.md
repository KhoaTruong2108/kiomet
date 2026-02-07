# Godot Project Setup - Kiomet GDScript Edition

## Cấu trúc dự án

```
godot_client/
├── project.godot          # Godot project configuration
├── scenes/                # Scene files (.tscn)
│   └── main.tscn         # Main game scene
├── scripts/               # GDScript source files
│   ├── data/              # Data structures
│   │   ├── unit.gd       # Unit types and Units class
│   │   ├── tower.gd      # Tower class
│   │   └── player.gd     # Player class
│   ├── game/              # Game logic
│   │   ├── world.gd      # World class (game state management)
│   │   ├── game_manager.gd # Main game manager
│   │   └── combat.gd     # Combat simulation system
│   └── ui/                # UI scripts (to be added)
└── assets/                # Game assets (to be added)
```

## Ported Components từ Rust

### ✅ Data Structures
- **Unit** - Enum 10 loại đơn vị theo Rust
- **Units** - Array-based system để quản lý unit counts
- **Tower** - Tower class với player ownership, units, và supply lines
- **Player** - Player management, alliances, tower ownership
- **World** - Game state với chunk-based spatial partitioning
- **Chunk** - Quản lý towers trong một khu vực

### ✅ Game Logic
- **Combat System** - Tính toán attack/defense power, simulate battles
- **Tick System** - Game ticks cho time progression
- **Tower Claiming** - Players có thể chiếm towers

### ⏳ TODO
- [ ] Combat execution trong world
- [ ] Unit production system
- [ ] Supply line logic
- [ ] Rendering/Graphics
- [ ] UI implementation (dialogs, overlays)
- [ ] Networking (optional, giữ Rust server)
- [ ] Save/Load game state
- [ ] Audio system

## Chạy game

1. Mở Godot 4.1+
2. Mở project từ thư mục `godot_client/`
3. Nhấn Run (F5)
4. Game sẽ khởi tạo 2 players, 3 towers, và một số units

## Khác biệt so với Rust version

- GDScript không có type system mạnh như Rust, nên sử dụng classes
- Chunk system sử dụng Dictionary thay vì Rust map types
- Combat logic được đơn giản hóa ban đầu
- Networking chưa được implement (có thể giữ Rust server)

## Notes

- Game speed có thể điều chỉnh qua `game_speed` variable
- Main game loop xử lý trong `GameManager._process()`
- Spatial queries dùng chunk-based system từ 10x10 tile chunks
