PtDesigns — Living and Bedroom Furniture v1.0

24 static 2D Household props for ordinary modern homes. Big pieces for living
rooms and bedrooms: sofa, loveseat, recliner, chaise, coffee and end tables,
TV cabinet, bookcase, double, single and bunk beds, dressers, wardrobe,
vanity, ottoman, room screen, mirror and coat rack.

Designed by PtDesigns, Packaged with AI tools. Released under CC0 1.0 (see
LICENSE.txt) — free for personal and commercial use, no attribution required.

WHAT THESE ARE (AND ARE NOT)
- Individual transparent PNG props (RGBA), mixed sizes (74–282 px wide, 98–289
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
- atlas.png — all sprites in one sheet (1128×1734).
- manifest.json — world scale, and per sprite: file, size, suggested pivot,
  atlas_rect [x, y, w, h] (top-left origin), scale_factor, approximate real
  size in metres, sha256.
- asset_index.csv — same data as a spreadsheet.
- previews/ — labelled contact sheets on dark and light backgrounds. For easy
  viewing each prop is enlarged by the whole-number nearest-neighbour factor
  shown in its cell; the sprite files are at true shared scale. The _2x sheets
  use larger cells.
- examples/ — 3 furnished example rooms (tiles drawn at 2x, props at their
  native size): 01_living_room, 02_bedroom, 03_guest_entry. Every prop in this
  pack appears at least once. The rooms are built from the separate free Cozy
  Shops Foundations tile pack (floor and wall tiles are not included here).
- source/source_sheet.png — the original generated sheet the sprites were cut
  from, before resizing (alpha-cleaned).
- LICENSE.txt, README.txt.

SPRITES
  No.  name                            size (px)
  01   three_seat_sofa                 264×201
  02   compact_loveseat                234×199
  03   recliner_with_footrest          228×218
  04   chaise_lounge                   241×197
  05   low_coffee_table                177×131
  06   square_end_table                84×112
  07   television_cabinet              203×148
  08   low_bookcase                    140×151
  09   double_bed                      282×242
  10   single_bed                      226×219
  11   wooden_bunk_bed                 239×255
  12   two_drawer_nightstand           93×99
  13   wide_six_drawer_dresser         201×174
  14   tall_five_drawer_chest          117×205
  15   double_door_wardrobe            198×289
  16   dressing_vanity_with_stool      150×212
  17   vanity_stool                    99×98
  18   bedroom_storage_bench           164×127
  19   fabric_ottoman                  105×104
  20   shoe_storage_cabinet            137×152
  21   entry_console_table             164×152
  22   folding_room_screen             208×235
  23   framed_wall_mirror              74×116
  24   freestanding_coat_rack          95×241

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
