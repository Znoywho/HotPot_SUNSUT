<div align="center">

<img src="docs/screenshots/logo.png" alt="Sôi Sùng Sục" width="560">

**Săn nguyên liệu bằng đánh theo lượt · Nấu lẩu · Bán cho khách · Đạt KPI mỗi ngày**

[![Chơi trên itch.io](https://img.shields.io/badge/Ch%C6%A1i%20ngay-itch.io-FA5C5C?style=for-the-badge&logo=itchdotio&logoColor=white)](https://znoywho.itch.io/soi-sung-suc)
<br>
![Thể loại](https://img.shields.io/badge/Th%E1%BB%83%20lo%E1%BA%A1i-Qu%E1%BA%A3n%20l%C3%BD%20qu%C3%A1n%20%2B%20%C4%90%C3%A1nh%20theo%20l%C6%B0%E1%BB%A3t-orange)
![WebGL 2](https://img.shields.io/badge/WebGL%202-GL%20Compatibility-990000?logo=webgl&logoColor=white)
![PR đã merge](https://img.shields.io/github/issues-pr-closed/Znoywho/HotPot_SUNSUT?label=PR%20%C4%91%C3%A3%20%C4%91%C3%B3ng)
<br>
![Nền tảng](https://img.shields.io/badge/N%E1%BB%81n%20t%E1%BA%A3ng-Web%20%C2%B7%20Desktop%20%C2%B7%20Mobile-2ea44f)
![Đồ án](https://img.shields.io/badge/%C4%90%E1%BB%93%20%C3%A1n-3%20tu%E1%BA%A7n%20%C2%B7%203%20ng%C6%B0%E1%BB%9Di-blueviolet)
![Cảm ứng](https://img.shields.io/badge/C%E1%BA%A3m%20%E1%BB%A9ng-M%C3%A0n%20ngang-8a2be2)
![GDScript](https://img.shields.io/badge/GDScript-355570?logo=godotengine&logoColor=white)
<br>
![Commit gần nhất](https://img.shields.io/github/last-commit/Znoywho/HotPot_SUNSUT?label=Commit%20g%E1%BA%A7n%20nh%E1%BA%A5t)
![Pixel art](https://img.shields.io/badge/%C4%90%E1%BB%93%20ho%E1%BA%A1-Pixel%20art%2032%C3%9732-ff69b4)
![Ngôn ngữ](https://img.shields.io/badge/Ng%C3%B4n%20ng%E1%BB%AF-Ti%E1%BA%BFng%20Vi%E1%BB%87t-da251d)
![Godot 4.7.2](https://img.shields.io/badge/Godot-4.7.2-478CBF?logo=godotengine&logoColor=white)

<img src="docs/screenshots/main_menu.png" alt="Menu chính" width="100%">

</div>

## Giới thiệu

**Sôi Sùng Sục** là game 2D pixel về một quán lẩu trên đỉnh núi. Mỗi ngày gồm 3 buổi:

| Buổi | Việc cần làm |
|---|---|
| **Sáng · Đi săn** (2:30) | Chọn bụi cỏ, đánh quái rau củ theo lượt để lấy nguyên liệu; đủ trận thì mở Boss |
| **Trưa · Nấu** (4:30) | Sơ chế nguyên liệu bằng mini-game, nấu nước cốt trên nhiều bếp (1 bộ nguyên liệu = 1 phần lẩu) |
| **Chiều tối · Bán** (3:15) | Xếp khách vào bàn, bưng lẩu, dọn bàn và sàn, giữ sao đánh giá |

Cuối ngày tổng kết **KPI**: không đạt là thua, đạt thì vào **cửa hàng** rồi sang ngày mới — KPI tăng dần theo doanh thu.
Lần đầu chơi sẽ vào **Ngày 0 hướng dẫn**: chơi thử trọn một ngày không có KPI, có mũi tên chỉ chỗ cần bấm, xong thì nhận 500k vốn khởi nghiệp.
Chơi được bằng chuột trên máy tính và **cảm ứng trên điện thoại** (màn ngang).

## Tính năng

- **Đánh theo lượt (ATB theo tốc độ):** 20 loại quái rau củ có nội tại riêng (độc, nổ, hồi máu, cuộn tròn…), Boss rơi **nguyên liệu hoàng kim** giá gấp 3, chế độ Tự đánh và tua x2.
- **Đòn đánh có lực:** sát thương hiện đúng lúc chạm, hitstop khựng hình, rung màn, nháy trắng, bẹp người, quái báo trước đòn (chớp đỏ + "!"), quái gục vỡ thành hạt pixel. Mỗi chiêu một kiểu: muôi gõ ra sao, Thái lát vệt chém chữ X, Hất lẩu ném giọt lẩu. Boss gục có impact frame và quay chậm.
- **Toàn bộ là pixel:** chữ thường dùng font **Ark Pixel 12px** (đủ dấu tiếng Việt, tắt khử răng cưa cho nét sắc); chữ in hoa (tên buổi, nút, HUD, số sát thương, Game Over) dùng font pixel do nhóm vẽ bằng code, mỗi buổi một bảng màu. HUD, hộp xác nhận và menu tạm dừng làm bằng bảng gỗ pixel; mua nâng cấp hay đóng dấu sổ tổng kết có hạt pixel bung ra.
- **Hướng dẫn có hình:** Ngày 0 chơi thử không KPI, mũi tên gợi ý trong lúc chơi; bảng **Cách chơi** mỗi buổi là các thẻ ảnh chụp từ game thật, có khung chỉ đúng chỗ cần bấm (mở lại được trong menu tạm dừng).
- **Sơ chế bằng thao tác chạm / kéo** (rửa, thái, lột, lăn viên, xiên…): mỗi bước một ô màu, cuối lượt ra **Kém / Thường / Thượng hạng** với huy chương và chữ pixel riêng. Thượng hạng nấu nước cốt nhanh hơn 15%, đồ nhúng bán đắt hơn 20%; Kém chậm hơn 10%, rẻ hơn 15%.
- **Cửa hàng 2 nhóm:**
  - **Quán lẩu:** Bếp (nồi, bếp, nhân viên, kho lạnh) · Quán (nội thất, thêm bàn, phí phục vụ) · **Trang trí**
  - **Đi săn:** Chiến đấu (dao, giáp, chí mạng, Long đao, Chiến bào) · **Vũ khí** · **Thú cưỡi**
- **Vũ khí:** Muôi canh, Dao phay, Xiên nướng, Chảo gang, Dao bầu hoàng kim — mua một lần, chọn 1 cái để cầm, mỗi món một kiểu (mạnh, nhanh, chí mạng).
- **Thú cưỡi:** Trâu nước đánh cùng đầu bếp và đứng trước chịu đòn, mạnh dần theo cấp.
- **Trang trí quán:** 17 món cho 6 chỗ (đồng hồ, tranh, kệ, mèo thần tài, góc quán, trên cửa), đặt món nào thấy món đó trong quán, mỗi món cộng tip.
- **Quán sống động:** nhóm khách 1–6 người, bàn tròn 6 ghế, khách gọi cả 7 món săn rơi ra và **đồ hoàng kim** (giá x3), sự kiện khách đặc biệt, dọn bàn / quét rác / lau sàn (nâng cấp **nhân viên** thì có người phụ bưng lẩu và dọn), mặc cả khi hết món, **bảng Khách đang chờ** cạnh phải (từng nhóm, thanh kiên nhẫn, số bàn chờ món / đang ăn).
- **Lưu tự động** sau mỗi ngày, **chuyển cảnh** bọt sôi với bầu trời theo giờ và tên buổi chữ pixel, mốc ngày 5/10/15 quái mạnh hơn.
- **Độ khó tăng dần cho người mới:** ngày 1 khách tới thưa (12 giây một nhóm), mỗi ngày dày thêm, từ ngày 5 là 6 giây một nhóm; hết sạch lẩu thì quán tạm ngừng đón khách thay vì để khách vào rồi bỏ về.

## Ảnh chụp

<table>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/hunt_map.png" alt="Sáng: đi săn" width="100%"><br><b>Sáng: đi săn</b><br><sub>Chọn bụi cỏ để săn nguyên liệu</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/battle.png" alt="Đánh theo lượt" width="100%"><br><b>Đánh theo lượt</b><br><sub>Vệt chém và số sát thương pixel</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/battle_crit.png" alt="Chí mạng" width="100%"><br><b>Chí mạng</b><br><sub>Khựng hình, nháy trắng, số vàng</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/transition_evening.png" alt="Chuyển cảnh" width="100%"><br><b>Chuyển cảnh</b><br><sub>Bầu trời theo giờ, tên buổi chữ pixel</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/cook.png" alt="Trưa: nấu lẩu" width="100%"><br><b>Trưa: nấu lẩu</b><br><sub>Nấu nước cốt trên nhiều bếp</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/prep_step.png" alt="Sơ chế" width="100%"><br><b>Sơ chế</b><br><sub>Mini-game chạm, giữ và kéo</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/sell.png" alt="Chiều tối: bán hàng" width="100%"><br><b>Chiều tối: bán hàng</b><br><sub>Quán 10 bàn, có đồ trang trí</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/clean_panel.png" alt="Dọn dẹp" width="100%"><br><b>Dọn dẹp</b><br><sub>Dọn bàn, nhặt rác, lau sàn</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/shop.png" alt="Cửa hàng" width="100%"><br><b>Cửa hàng</b><br><sub>2 nhóm: Quán lẩu và Đi săn</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/shop_decor.png" alt="Trang trí" width="100%"><br><b>Trang trí</b><br><sub>Mua đồ đặt trong quán</sub></td>
  </tr>
  <tr>
    <td width="50%" align="center"><img src="docs/screenshots/shop_weapons.png" alt="Vũ khí" width="100%"><br><b>Vũ khí</b><br><sub>Chọn 1 món để cầm đi săn</sub></td>
    <td width="50%" align="center"><img src="docs/screenshots/shop_mount.png" alt="Thú cưỡi" width="100%"><br><b>Thú cưỡi</b><br><sub>Trâu nước đánh cùng đầu bếp</sub></td>
  </tr>
  <tr>
    <td colspan="2" align="center"><img src="docs/screenshots/how_to_play.png" alt="Cách chơi" width="50%"><br><b>Cách chơi</b><br><sub>Thẻ ảnh chụp, khung chỉ đúng chỗ cần bấm</sub></td>
  </tr>
</table>

<sub>Ảnh chụp ở Ngày 8, đã nâng cấp bàn, bếp, nhân viên, nội thất và đặt đồ trang trí. Có thể chụp lại tự động bằng `tools/capture_readme_shots.gd`.</sub>

**Nhóm:** Lê Thiên Hạo · Đỗ Hoàng Hải · Nguyễn Ngọc Minh Tuấn

## Quảng bá

Mọi bài đăng đều dẫn về trang [itch.io](https://znoywho.itch.io/soi-sung-suc), chơi ngay trên trình duyệt / điện thoại.

- **Clip ngắn 10–20 giây** (TikTok, Reels, Shorts), mỗi clip khoe một khoảnh khắc: kết liễu boss, bò tót nổ, minigame sơ chế, quán lên đèn, Game Over.
- **Cộng đồng làm game:** nhóm Facebook game indie Việt, Reddit r/godot, r/IndieGaming, r/PixelArt, `#screenshotsaturday`.
- **Devlog trên itch:** làm hiệu ứng đánh nhau có lực, vẽ font pixel tiếng Việt đủ dấu.
- **Thử thách kỷ lục:** chụp màn Game Over khoe số ngày trụ được.

Kế hoạch chi tiết (chuẩn bị trang itch, lịch đăng, đo kết quả): [`docs/QUANG_BA.md`](docs/QUANG_BA.md)

## Cài đặt

- **Godot 4.7.2** (bản thường, không phải .NET). Cả nhóm dùng **cùng phiên bản**.
- Mở Godot → Import → chọn `project.godot` → F5 để chạy.

## Chơi trên web / đẩy lên itch.io

```bash
./tools/build_web.sh          # export ra build/web và build/soi-sung-suc-web.zip
./tools/build_web.sh serve    # thử trên trình duyệt: http://localhost:8000
./tools/build_web.sh push     # đẩy lên itch.io (cần butler login + ITCH_TARGET)
```

Cần cài export templates 4.7.2. Chi tiết xem mục "Phát hành lên itch.io" trong [`docs/PLAN.md`](docs/PLAN.md).
Asset bên ngoài phải ghi vào [`CREDITS.md`](CREDITS.md).

## Vòng lặp game

```
Lần đầu: Ngày 0 hướng dẫn (đủ 3 buổi, không KPI) → nhận 500k → Cửa hàng

Menu → [Sáng: Săn 2:30] → [Trưa: Nấu 4:30] → [Chiều tối: Bán 3:15] → Tổng kết KPI
                ↑                                                   │
                └──────────────── Cửa hàng ←── đạt ─────────────────┤
                                                    không đạt → Game Over
```

## Cấu trúc

| Thư mục | Nội dung |
|---|---|
| `autoload/` | `GameState` (tiền, ngày, KPI, kho, nâng cấp, vũ khí, đồ trang trí), `DayManager` (chuyển buổi + chuyển cảnh, đồng hồ), `SaveManager`, `Database` (danh sách dữ liệu) |
| `data/classes/` | Class Resource: `CombatantData`, `BrothData`, `UpgradeData`, `WeaponData`, `DecorData` |
| `data/combatants/`, `broths/`, `upgrades/`, `weapons/`, `decor/` | File `.tres` chứa **số liệu cân bằng** (giá, chỉ số, % tip). Chỉnh trong Inspector, không cần sửa code |
| `scenes/hunt/combat/` | `Battle` (ATB theo tốc đánh), `Combatant`, `Passive`, `StatusEffect` |
| `scenes/hunt/combat/passives/` | Nội tại từng quái |
| `scenes/hunt/ui/` | Giao diện trận: `BattleJuice` (hitstop, rung màn, zoom, impact frame), `FxParticles`, `DamageNumber`, `HuntFX` |
| `scenes/common/` | HUD, nút pixel (`PixelButton`), menu tạm dừng, cài đặt, bảng Cách chơi (`HowToPlay`), mũi tên gợi ý (`TutorialPointer`), hạt pixel (`ParticleBurst`), chuyển cảnh, `DecorArt` (vẽ đồ trang trí) |
| `scenes/shop/`, `cook/`, `sell/`, `hunt/` | Cửa hàng, bếp, quán, đi săn |
| `assets/` | Hình, âm thanh, font (Ark Pixel 12px: đủ dấu tiếng Việt, font mặc định của project) |
| `assets/fonts/pixel_title/` | Font pixel chữ in hoa tự vẽ (`make_pixel_title_font.py`). Dùng: `PixelTitle.style(nút_hoặc_nhãn, cỡ_chữ)` |
| `assets/sprites/fx/make_combat_fx.py` | Vẽ hiệu ứng chiến đấu pixel (tia chạm, vệt chém, vòng xung kích...) |
| `tools/build_web.sh` | Export bản Web và push lên itch.io |
| `tools/make_*.py` | Vẽ ảnh pixel bằng code: ảnh bìa itch (`make_cover`), logo (`make_title_logo`), icon cửa hàng, nền menu, sổ tổng kết, hoạt ảnh nhân vật, lớp cửa sổ |
| `tools/capture_tutorial_shots.gd`, `capture_readme_shots.gd` | Chụp ảnh từ game thật cho bảng Cách chơi và cho README |

**Thêm dữ liệu mới:** tạo `.tres` (chuột phải → New Resource → chọn class), rồi thêm vào `autoload/database.gd`.

**Thêm nội tại mới:** tạo script `extends Passive`, override hook cần dùng (`on_damaged`, `on_death`, ...), rồi kéo vào ô `passive` của quái.

## Phân công

| Người | Mảng | Tìm `TODO(...)` |
|---|---|---|
| Hạo | Core loop, KPI, cửa hàng nâng cấp, save/load, tích hợp | `TODO(Hạo)` |
| Hải | Săn nguyên liệu: combat UI, nội tại, boss, đồ rơi | `TODO(Hải)` |
| Tuấn | Nấu và bán hàng: bếp, khách, bàn, xe đẩy, tip, sao | `TODO(Tuấn)` |
| Cả nhóm | Các con số cần chốt | `TODO(nhóm)` |

Kế hoạch 3 tuần: [`docs/PLAN.md`](docs/PLAN.md)

## Dùng Claude Code

Phân công và quy tắc cho Claude nằm trong [`.claude/CLAUDE.md`](.claude/CLAUDE.md) (mã task S01–S25).
Mỗi người tạo file `CLAUDE.local.md` ở thư mục gốc (đã nằm trong `.gitignore`) để Claude biết mình là ai.
Claude chỉ sửa code trong phần của bạn, thấy lỗi ở phần người khác thì báo lại chứ không tự sửa.

**Hải:**
```markdown
# Current user
- I am Member 2 — Đỗ Hoàng Hải, responsible for hunting/combat and art assets.
- My area: `scenes/hunt/`, `data/combatants/`, `assets/sprites/`, `CREDITS.md` entries (see task list in `.claude/CLAUDE.md`).
- Everything else belongs to Member 1 (Hạo) or Member 3 (Tuấn): report issues there, do not edit.
```

**Tuấn:**
```markdown
# Current user
- I am Member 3 — Nguyễn Ngọc Minh Tuấn, responsible for the kitchen and restaurant (cook & sell).
- My area: `scenes/cook/`, `scenes/sell/`, `data/broths/` (see task list in `.claude/CLAUDE.md`).
- Everything else belongs to Member 1 (Hạo) or Member 2 (Hải): report issues there, do not edit.
```

## Quy ước

- Tên file/thư mục `snake_case`, class `PascalCase`, thụt lề bằng **tab**.
- **Không để 2 người cùng sửa một file `.tscn`**, vì file scene rất dễ conflict khi merge.
- Mỗi tính năng làm trên một branch riêng (`feat/hunt-ui`, ...), merge vào `main` khi đã chạy được.
- Không commit thư mục `.godot/` (đã có trong `.gitignore`).
- **Game phải chơi được bằng cảm ứng trên điện thoại** (màn ngang): nút to, không dùng hover/tooltip, chuột phải hay bàn phím. Chi tiết trong `docs/PLAN.md`.
