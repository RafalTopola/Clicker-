PtDesigns — Everyday Household Essentials v1.0

24 static 2D Household props for ordinary modern homes. Small everyday items
for any home: cleaning gear, laundry basket and hamper, toaster and kettle,
bathroom bits, a TV remote, power strip, sneakers, key tray, grocery bag and a
delivery box.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (30–100 px wide, 36–171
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
- atlas.png — all sprites in one sheet (400×1026).
- manifest.json — world scale, and per sprite: file, size, suggested pivot,
  atlas_rect [x, y, w, h] (top-left origin), scale_factor, approximate real
  size in metres, sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds. For easy
  viewing each prop is enlarged by the whole-number nearest-neighbour factor
  shown in its cell; the sprite files are at true shared scale. The _2x sheets
  use larger cells.
- examples/ — 3 furnished example rooms (tiles drawn at 2x, props at their
  native size): 01_cleaning_laundry, 02_kitchen_entry, 03_living_bath. Every
  prop in this pack appears at least once. The rooms are built from the
  separate free Cozy Shops Foundations tile pack (floor and wall tiles are not
  included here), and also use six support furniture pieces from other
  PtDesigns packs (sofa, coffee table, side table, farmhouse table, kitchen
  hutch, baking island), which are not included in this download.
- source/source_sheet.png — the original generated sheet the sprites were cut
  from, before resizing (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                            size (px)
  01   upright_vacuum_cleaner          70×121
  02   mop_and_wringer_bucket          100×171
  03   dustpan_and_hand_brush          55×55
  04   cleaning_spray_bottle           30×48
  05   open_laundry_basket             94×78
  06   detergent_jug                   44×58
  07   folded_bath_towels              69×63
  08   lidded_wicker_hamper            76×94
  09   dish_drying_rack                78×68
  10   two_slot_toaster                52×51
  11   electric_kettle                 49×55
  12   pedal_trash_can                 59×89
  13   toilet_paper_stand              54×89
  14   soap_dispenser                  30×41
  15   toothbrush_cup                  30×42
  16   digital_bathroom_scale          60×45
  17   television_remote               41×39
  18   tissue_box                      46×43
  19   power_strip                     46×39
  20   folded_ironing_board            76×143
  21   sneaker_pair                    64×52
  22   key_tray                        44×36
  23   reusable_grocery_bag            64×74
  24   delivery_box                    85×83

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

PtDesigns
