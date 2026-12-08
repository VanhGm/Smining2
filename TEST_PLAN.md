# Manual acceptance checks (NOT executed)

Use a flat private test world with survival mode, blocks at known coordinates, and a pickaxe in hotbar. Ensure server allowlist set if multiplayer.

| Test | Expected |
|---|---|
| Launch with new config | Starts OFF, radius 5, 19 default blocks, no waypoint |
| Exposed diamond ore 3 blocks away | Looks at ore, selects suitable tool, attacks only when crosshair matches |
| Diamond ore behind stone, no exposed face | Does not select or break stone |
| Two exposed ores at different distances | Chooses nearer ore on scan |
| Ore outside reach but inside radius | Approaches on a flat, supported path, then mines |
| Empty area with two waypoints | Follows flat route, repeats if loop on |
| Wall in path | Attempts flat BFS around wall; stops if blocked |
| Gap/unsupported block | Does not intentionally route through gap |
| Open chat during mining | Releases attack and movement |
| Disconnect/respawn/dimension change | Stops if world changes or player is unavailable |
| Save, change, load preset | Restores block list, tool selection, radius, route; remains stopped |
| Server allowlist absent | Start refused on dedicated server |
| Block changes after mining | Observed count increments, HUD updates |
| Custom drill in slot 4 | `/smm tool 4` uses slot 4 |

These are expected behaviours, not passed tests. Check client logs, server block events, and route collisions before longer runs.

## Cross-launcher checks (not executed)
- Run clean instance on FCL and Prism using the same compiled JAR. Check launch and logs.
- Use `/smm menu`; verify buttons accept touch/click, opening menu releases attack/walk, start closes menu, stop releases input.
- Set scan interval 5 and 10; verify FPS/tick behavior with and without targets; check HUD scale and position at small resolutions.
- Save a named preset via chat, modify values, reload, verify persistence.
