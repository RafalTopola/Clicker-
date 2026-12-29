PtDesigns — Electronics and Home Details v1.0

24 static 2D Household props for ordinary modern homes. Home office,
entertainment and finishing touches: desk, office chair, monitor, PC tower,
laptop, keyboard, TV, console, speakers, router, printer, fan, lamps, clocks,
photo frames, a monstera, smart speaker, headphones, phone dock, handheld
console and radio.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (32–173 px wide, 37–216
  px tall).
- Painted pixel-art style with an isometric-inspired viewpoint; larger pieces
  keep soft anti-aliased edges, small items have crisper ones.
- All props share one consistent scale: 256 px per floor tile (a 256×128
  isometric tile, about 1.5 m per tile edge and 100 px per metre of height;
  Cozy Shops Foundations tiles at 2x).
- Not a tile set or grid-aligned, and not animated (single frame per prop).

CONTENTS
- sprites/ — 24 trimmed PNGs, 8 px transparent padding on every side, named
  NN_name.png.
- atlas.png — all sprites in one sheet (692×1296).
- manifest.json — world scale, and per sprite: file, size, suggested pivot,
  atlas_rect [x, y, w, h] (top-left origin), scale_factor, approximate real
  size in metres, sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds. For easy
  viewing each prop is enlarged by the whole-number nearest-neighbour factor
  shown in its cell; the sprite files are at true shared scale. The _2x sheets
  use larger cells.
- examples/ — 3 furnished example rooms (tiles drawn at 2x, props at their
  native size): 01_home_office, 02_entertainment, 03_home_details. Every prop
  in this pack appears at least once. The rooms are built from the separate
  free Cozy Shops Foundations tile pack (floor and wall tiles are not included
  here), and also use four support pieces from the Living and Bedroom
  Furniture pack (coffee table, TV cabinet, nightstand, console table), which
  are not included in this download.
- source/source_sheet.png — the original generated sheet the sprites were cut
  from, before resizing (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                            size (px)
  01   computer_desk                   173×150
  02   swivel_office_chair             125×173
  03   desktop_monitor                 83×82
  04   computer_tower                  68×89
  05   open_laptop                     60×57
  06   keyboard_mouse_set              60×44
  07   widescreen_television           127×121
  08   game_console_controller_set     77×84
  09   bookshelf_speaker_pair          87×77
  10   wireless_router                 47×49
  11   desktop_printer                 73×68
  12   tabletop_fan                    60×69
  13   brass_floor_lamp                85×216
  14   adjustable_desk_lamp            54×73
  15   round_wall_clock                53×57
  16   twin_bell_alarm_clock           35×43
  17   freestanding_photo_frame_pair   55×46
  18   potted_monstera                 125×131
  19   copper_pendant_lamp             70×92
  20   cylindrical_smart_speaker       32×40
  21   headphones_on_stand             46×54
  22   smartphone_charging_dock        34×43
  23   handheld_game_console           45×37
  24   portable_radio                  46×53

USING IN GODOT 4
Tested in Godot 4.7.2 (Compatibility renderer): all 24 sprites import, match
their atlas regions pixel-for-pixel and display correctly.
- Set Project Settings → Rendering → Textures → Default Texture Filter =
  Nearest; leave mipmaps off.
- Sprite2D: centered = false, offset = -pivot_pixels (from manifest.json), so
  the node position is the prop's ground point.
- Atlas: AtlasTexture with atlas = atlas.png and region = Rect2(atlas_rect).
- Use every prop at the same scale; scale the whole scene by whole numbers for
  a crisp look.

PIVOTS
Suggested pivot is bottom-centre (width/2, height−8) — the bottom of the 8 px
padding. It is not a measured ground-contact point: wall-mounted, hanging and
tabletop items need adjustment.

ROOM TILES
These props share the 128×64 isometric look of the free PtDesigns Cozy Shops
Foundations tile pack, which the example rooms use. Tile pieces use a 132×196
canvas with origin (66,130); a piece at map cell (u, v) is drawn at (origin_x
+ 64*(u-v) - 66, origin_y + 32*(u+v) - 130). To match these props, draw the
tiles at 2x (nearest-neighbour): (origin_x + 128*(u-v) - 132, origin_y +
64*(u+v) - 260).

KNOWN LIMITATIONS
- One viewpoint only: no rotations, alternate views, animation or collision
  shapes.

QC APPLIED FOR V1.0
- Opaque areas made fully opaque (body pixels were stored slightly below full
  alpha); edge anti-aliasing is kept.
- Invisible alpha haze removed around every sprite; hidden RGB under fully
  transparent pixels zeroed (prevents halos when filtering).
- Resized to one shared real-world scale: small items reduced with nearest-
  neighbour at whole-number factors (1/2 to 1/8); a few furniture pieces use
  3/4 or 2/3 with a crisp method that only copies existing pixels. No blur, no
  new colours or semi-transparent pixels.
- PNG metadata chunks stripped.
- Verified: every PNG opens, RGBA, consistent 8 px padding, no clipping, no
  empty or duplicate sprites, manifest/CSV sizes and atlas rects match the
  sprites pixel-for-pixel.
- 08 game_console_controller_set — console: black centre band filled to match
  the white shell (generic design); controller face buttons recoloured from
  four colours to plain grey (sprite, atlas, source sheet and examples).

PtDesigns
