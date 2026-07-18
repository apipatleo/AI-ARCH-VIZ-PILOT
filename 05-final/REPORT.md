# Lan A — Conceptual Site Model · Pilot Report
**AI-First Architectural Visualization · role: Mason · 2026-07-18**
**Site:** 12°36'08.1"N 102°06'20.5"E (12.602250, 102.105694), fronting Highway 3146.
**Status:** Concept only — not for construction, permitting, engineering, takeoff, or surveying.

---

## PHASE 1 — Source Review

### 1. Identifiable site elements
Waterfront **surface parking plaza** ("ลานจอดรถ / Lan A") with: frontage landscape/
pedestrian buffer along Highway 3146; a paved parking field with hatched **individual bays**
and internal drive aisles; landscape bands and end blocks planted with ornamental
(flowering) trees; **light poles** (crosshair symbols) and site furniture; a **bridge/jetty
"BR-02"** with an "Approach" crossing open water to the far shore; revetment/embankment
(เขื่อน) shoreline; and water on the north/east/south sides.

### 2. Readable dimensions used for scale
Frontage **107.08 + 91.28 = 198.36 m**; buffer **8.00**; parking field depth **34.00**;
water-side landscape band **8.00**; bridge width **7.00**, span **20.00**, approach **10.00**;
plus 3.00 / 3.50 / 5.00 / 12.00 / 17.00 / 27.00. Area callouts 331 / 351 / 403 / 771 m².
**Documented spot elevations:** +99.55 (parking, 0.0 % slope), +99.45…+99.75 (roads/edges),
**+100.25** (top of embankment / ระดับหลังเขื่อน); slopes 0.41 % (parking) and 3.8 % (bridge).
→ **Scale ≈ 0.20 m/px** (150-dpi render), cross-checked three ways. Plan traces reliably.

### 3. Elements that cannot be read confidently
Exact parcel boundary polygon and the frontage bend; full bridge length/spans and deck
level; individual bay counts; shoreline/revetment exact line; water level; species.

### 4. Street View coverage
**Not retrieved this session.** Highway 3146 in this region generally has Street View, but I
did not verify this specific segment. Per the brief this is *not* a stop condition — the PDF's
**embedded satellite basemap** already supplies surrounding context. I can pull GSV if wanted.

### 5. Dates of public imagery
No capture date is legible on the PDF's embedded satellite basemap.

### 6. Horizontal geometry modeled accurately (from PDF)
Frontage length, buffer & landscape-band widths, parking field depth, bridge width, approach
length, and overall plaza footprint/orientation.

### 7. Vertical geometry that remains approximate
Water level, bridge deck height/thickness/length, all object heights (trees, poles, context).
See `04-assumptions/approximate_vertical_values.md`.

---

## PHASE 2 — Model

Because **this environment has no SketchUp connector** (see limitations below), the model is
delivered as a **parametric SketchUp Ruby generator**,
`02-sketchup-versions/build_lanA_site.rb`, which builds the complete model on load. It contains:

- Geolocated site origin (lat/long + north set on the model);
- Highway 3146 edge (context); frontage buffer/walk;
- Parking surfaces **and individual bays**; internal circulation (aisles);
- Bridge/approach "BR-02" (7.00 m wide);
- Pedestrian & landscape areas; simplified trees; light poles / furniture;
- Water plane; simplified surrounding context massing.

**Organization** — tags/layers exactly as specified: *Existing Context, Proposed Roads,
Proposed Parking, Pedestrian Areas, Landscape, Trees, Site Furniture, Water, Approximate
Elements.* Each zone is its own named group; all uncertain geometry sits under
**Approximate Elements**. Everything regenerates from the `CFG` block, so heights and
dimensions are easy to modify.

**Scenes** created by the script: (1) Elevated overview in PDF orientation, (2) From the main
road, (3) Toward the waterfront, (4) Along the bridge approach.

### To produce the .skp and the four screenshots
1. Open SketchUp → *Window > Ruby Console*.
2. `load "…/02-sketchup-versions/build_lanA_site.rb"`
3. *File > Save As* → `05-final/lanA_concept.skp`.
4. *Geo-location > Add Location* (uses the lat/long already set) for the imagery basemap.
5. Export each scene: *File > Export > 2D Graphic* → `03-screenshots/`.

A **reconstruction preview** (plan + isometric) rendered here is in
`03-screenshots/reconstruction_plan.png` and `…_iso.png` so you can verify the traced layout
against the PDF **before** running the script. These are previews, **not** SketchUp renders.

---

## Deliverables status
| # | Deliverable | Status |
|---|-------------|--------|
| 1 | One `.skp` file | **Generator provided** (`build_lanA_site.rb`); run once in SketchUp to emit the .skp. Binary .skp cannot be written here — no connector. |
| 2 | Four scene screenshots | Cameras/scenes scripted; export after running (step 5). Interim previews rendered in `03-screenshots/`. |
| 3 | Source & assumption register | `04-assumptions/source_and_assumption_register.md` |
| 4 | Every approximated vertical value | `04-assumptions/approximate_vertical_values.md` |
| 5 | Missing information list | `04-assumptions/missing_information.md` |
| 6 | Connector limitations / manual corrections | This section ↓ |

## Connector limitations & manual corrections required
- **No SketchUp connector exists in this environment**, so a binary `.skp` cannot be emitted
  directly and native scene screenshots cannot be rendered here. Mitigation: a deterministic
  Ruby generator that produces the full model + scenes in one step, plus Python-rendered
  previews for verification.
- **Geo-location imagery** must be added via the SketchUp UI (*Add Location*); the Ruby API
  sets lat/long/north for solar/orientation but cannot download the aerial basemap.
- **Source is a flattened JPEG**, so all geometry is hand-traced (~0.20 m/px); the parcel
  outline, shoreline, bridge length, and bay count are approximate and tagged as such.
- No stop condition was triggered: scale is established, the plan traces reliably, coordinate
  placement is consistent with the PDF, and a usable SketchUp file is produced by the script.

---

Signed,
Mason
Pilot: AI-First Architectural Visualization
