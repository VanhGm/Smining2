# Smart Mining Macro 0.2.0 — Minecraft 26.3 / Fabric

Project mã nguồn thử nghiệm cho Singleplayer hoặc server replica do bạn quản lý. Chưa được compile/chạy thực tế trong môi trường Minecraft. Không phải file JAR cài trực tiếp.

## Build
1. Cài JDK 25 (JAVA_HOME trỏ tới JDK 25) và Gradle 9.8.2. Mở terminal ở thư mục chứa build.gradle.
2. Chạy `gradle build` (Windows có thể dùng `gradle.bat build`). Kết quả dự kiến: `build/libs/SmartMiningMacro-26.3-Fabric-0.2.0.jar`. Không dùng file `-sources.jar` để chơi.
3. Cài Fabric Loader 0.20.1 cho Minecraft 26.3 và Fabric API 0.169.0+26.3; đưa Fabric API và JAR vừa build vào `.minecraft/mods`.
4. Có thể chạy `gradle runClient` để thử trong dev client. Nếu dùng IDE, import thư mục này dưới dạng Gradle project và chọn JDK 25.

Không kèm Gradle wrapper binary do môi trường tạo project không tải được dependency. Bạn có thể tự tạo bằng `gradle wrapper --gradle-version 9.8.2` rồi chạy `./gradlew build` (Windows: `gradlew.bat build`).

Versions lấy từ nhánh 26.3 của Fabric example mod: https://github.com/FabricMC/fabric-example-mod/tree/26.3 . Loom snapshot có thể thay đổi; nếu resolve lỗi, đối chiếu https://fabricmc.net/develop/.

## Quick start
- Vào server replica, `/smm server allow` để ghi nhận đúng địa chỉ hiện tại (Singleplayer không cần).
- Đứng ở vị trí đi bộ được, `/smm wp add`, đi đến điểm tiếp theo, `/smm wp add`.
- `/smm preset save mine1`, `/smm start`. Dừng bằng `/smm stop`. Mở chat/menu sẽ tạm nhả phím.
- `/smm preset load mine1` rồi `/smm start` để chạy lại. Mod mặc định OFF mỗi lần khởi động, ngắt khi đổi world/disconnect.

## Commands
| Command | Meaning |
|---|---|
| `/smm start`, `/smm stop`, `/smm toggle` | Điều khiển |
| `/smm status` | Trạng thái, số block quan sát đổi, thống kê theo ID |
| `/smm radius 5` | Bán kính 1–12 block |
| `/smm blocks list` | Danh sách block |
| `/smm blocks add minecraft:prismarine minecraft:blue_wool` | Thêm ID vanilla hoặc mod đã đăng ký |
| `/smm blocks remove minecraft:coal_ore` | Bỏ block |
| `/smm blocks reset` / `clear` | Khôi phục quặng vanilla / xóa hết |
| `/smm wp add` | Thêm tọa độ chân hiện tại |
| `/smm wp add 10 65 20` | Thêm waypoint tọa độ |
| `/smm wp list` / `remove 1` / `clear` | Xem / xóa điểm thứ 1 / xóa tất cả |
| `/smm loop on` / `off` | Lặp route |
| `/smm tool auto` / `tool 3` | Chọn tool vanilla tự động / ép slot 3 |
| `/smm hud on` / `off` | HUD |
| `/smm preset save mithril` / `load mithril` | Lưu / nạp preset |
| `/smm preset list` / `delete mithril` | Xem / xóa preset |
| `/smm server allow` / `revoke` / `list` | Danh sách địa chỉ server test |
| `/smm reload` | Dừng và đọc lại config |

## Behaviour and limitations
- Scan theo hình cầu quanh tọa độ chân, mặc định 5; raycast OUTLINE từ mắt vào sáu tâm mặt block. Chỉ chấp nhận khi ray đầu tiên chạm target. Không đào xuyên block khác, không tìm quặng ẩn. Một số block chỉ lộ ở góc có thể không được chọn.
- Target gần nhất theo khoảng cách đến tâm block; kiểm tra tầm với thật của player. Xoay camera, kiểm tra hitResult vanilla trùng target rồi giữ keyAttack. Tool dùng tốc độ phá block cơ bản và ưu tiên tool thu được drop; enchantments/custom mining speed của replica chưa được tính. Dùng `/smm tool N` cho drill custom.
- Di chuyển BFS trên mặt bằng cùng Y, tối đa vùng 18 block quanh người; không nhảy, leo, phá vật cản, đi slab hoặc bơi. Lộ trình dài đi từng đoạn; có thể kẹt ở đường vòng phức tạp, tự dừng nếu waypoint không tới được. Chưa có xử lý đầy đủ các hazard/mob/địa hình động. Tạo route trên sàn phẳng.
- Đếm **block đổi trạng thái quan sát từ client**, không phải server-confirmed drops, không chính xác nếu quặng regen tức thì hoặc người khác đào. Tốc độ tính trên tick hoạt động, không phải thời gian thực khi game lag. HUD không hiển thị coin/XP.
- Preset chứa radius, blocks, tool, HUD, loop, waypoints. Server allowlist giữ độc lập; preset không thể thêm server. Waypoint chưa lưu dimension, dùng đúng map và cao độ.
- Không có anti-cheat bypass, packet spoofing, reconnect tự động, hay tự đăng nhập.
- Đây là bản prototype chưa qua kiểm thử thực tế. Trước khi chạy dài, xem TEST_PLAN.md. Có thể cần chỉnh API nếu Fabric 26.3 thay đổi so với tài liệu.

Config: `.minecraft/config/smartmining/config.json`; presets: `.minecraft/config/smartmining/presets/<name>.json`.

## FCL (Android) / Prism (PC) — same JAR
- Install Minecraft 26.3, Java 25, Fabric Loader and Fabric API for 26.3.
- FCL: open the selected instance's game folder, install the compiled JAR under mods. Use a launcher/runtime that supports 26.3 and SDL3. Prism: Edit instance > Mods > Add file.
- Open `/smm menu` in chat for touch-friendly vanilla buttons (start, stop, radius, scan interval, HUD, add waypoint, loop, save active preset). Named preset loading and block editing remain chat commands.
- `/smm scan 5` sets scan interval in ticks (2–20). `/smm hudpos 5 5` moves the HUD; `/smm hudscale 80` scales it (60–150%).
- GUI pauses automation while open. Start closes the menu.
- Android and desktop runtime testing has not been performed.

## Build without installing Gradle on your device
1. Create a private GitHub repository and upload the extracted project contents (including hidden `.github/workflows/build.yml`) to its root.
2. Enable Actions if necessary. Under Actions select **Build Fabric mod** > Run workflow.
3. Only after a successful build, open the run's Artifacts and download **SmartMiningMacro-26.3-Fabric**. Extract its ZIP; install the JAR inside. If the build fails, use the build log for troubleshooting; no working binary is implied.
4. Windows alternative: run `BUILD_WINDOWS.bat` with JDK 25 and Gradle 9.8.2 installed.

Build status: source reviewed only; this environment lacks JDK 25 and cannot resolve maven.fabricmc.net. CI workflow has not been run.
