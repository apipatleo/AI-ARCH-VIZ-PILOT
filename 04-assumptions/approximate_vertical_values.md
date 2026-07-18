# Approximate / Assumed VERTICAL values — Lan A concept model

Every value here is an **assumption** introduced by the modeller because the PDF supplies
no such elevation/height. They are conservative concept placeholders and are easy to change
in the `CFG` block of `02-sketchup-versions/build_lanA_site.rb`.

| Element | Assumed value | Notes / how to revise |
|---------|--------------|------------------------|
| Water surface level | **+97.80 m** | Unknown. Set to the actual reservoir/river normal level if known. `CFG[:z_water]` |
| Bridge deck rise (above +99.55) | **+1.60 m** (≈ deck top +101.2) | Only one 20.00 m span was dimensioned; true profile unknown. `CFG[:bridge_rise]` |
| Bridge deck thickness | **0.50 m** | `CFG` (hard-coded 0.5 in builder) |
| Bridge parapet/railing height | **1.10 m** | builder |
| Bridge total length | **≈105 m** | traced, not dimensioned end-to-end. `CFG[:bridge_len]` |
| Paving / curb visual thickness | **0.15 m** | `CFG[:slab_curb]` |
| Base pad depth (below grade) | **0.50 m** | `CFG[:pad_depth]` |
| Tree trunk height | **2.0 m** | `CFG[:tree_trunk_h]` |
| Tree canopy top / radius | **6.0 m / 2.5 m** | `CFG[:tree_canopy_h]`, `[:tree_canopy_r]` |
| Light pole height | **6.0 m** | `CFG[:pole_h]` |
| Context building height | **6.0 m** | `CFG[:context_bldg_h]` |

**PDF-DOCUMENTED elevations (NOT assumptions, retained as-is):**
+99.55 parking, +99.45…+99.75 road/edges, ~+99.70 landscape, +100.25 top-of-embankment,
slopes 0.0 % / 0.41 % (parking) and 3.8 % (bridge).
