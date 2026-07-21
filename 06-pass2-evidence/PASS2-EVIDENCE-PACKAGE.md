# PASS-2 EVIDENCE ACQUISITION & ACCEPTANCE PACKAGE
### Lan A waterfront plaza · 12.602250, 102.105694 · Highway 3146

**Role:** Mason · **Date:** 2026-07-18 · **Status:** Evidence specification only — **no modeling.**

> **Why this exists.** Pass 1 passed every automated check (19/19) and was still rejected on
> visual quality and business usefulness. Dimensional correctness is necessary but **not
> sufficient**. Pass 2 therefore acquires *real visual evidence first*, and defines the
> acceptance bar *before* any modeling begins.

---

## 1. SITE EVIDENCE CHECKLIST

### A. Photographic (see §2 for stations)
- [ ] A1 — Frontage sequence along Highway 3146 (approach from both directions)
- [ ] A2 — Parking plaza interior (surface, bays, kerbs, aisles)
- [ ] A3 — Waterfront edge / revetment (เขื่อน) along its full length
- [ ] A4 — Bridge BR-02: head, deck, mid-span, far landing, and **from the water side**
- [ ] A5 — **Far-shore view back at the whole site** (the single most important image)
- [ ] A6 — Landscape: every tree type, planting beds, ground cover
- [ ] A7 — Site furniture: light poles, benches, bins, bollards, signage, railings
- [ ] A8 — Material close-ups (§3-F) — paving, kerb, revetment stone, parapet, pole base
- [ ] A9 — 360° panorama at plaza centre and at bridge head
- [ ] A10 — Context: buildings opposite the highway, adjacent land uses, far shore

### B. Dimensional (see §3)
- [ ] B1 — **Water level** relative to embankment crest ← *the #1 unknown from Pass 1*
- [ ] B2 — Bridge: total length, span count/lengths, deck width, soffit, clearance, parapet
- [ ] B3 — Parking: bay size, bay count, aisle width, kerb height
- [ ] B4 — Buffer/walkway widths, kerb profile
- [ ] B5 — Revetment: crest level, slope, height, stone size
- [ ] B6 — Tree dimensions and spacing; pole heights and spacing
- [ ] B7 — Spot levels across the site (confirm +99.45…+100.25 range)

### C. Remote / desk
- [ ] C1 — Current georeferenced satellite imagery (§4)
- [ ] C2 — Street View / road-level imagery capture along 3146 (if it exists)
- [ ] C3 — Any DWG/DXF/SHP, survey, or bridge GA drawing that can be obtained
- [ ] C4 — Capture dates recorded for every remote source

### D. Acceptance references
- [ ] D1 — **≥5 reference images approved by Leo** defining the required visual standard
- [ ] D2 — Written note per reference: what specifically is being matched (mood, material
      realism, vegetation, camera height, time of day, level of finish)

---

## 2. PHOTO POSITIONS AND DIRECTIONS

**Site frame** (calibrated Pass 1): `a` = metres along the frontage from the NW corner;
`b` = metres into the site, perpendicular, toward the water.
Key bearings: **along frontage SE = 150°**, **NW = 330°**, **into site / to water = 60°**,
**water back to road = 240°**.

| ID | a / b (m) | Bearing | Latitude | Longitude | Purpose |
|---|---|---|---|---|---|
| ST01 | -15 / 4 | 150 | 12.603018 | 102.105022 | Road approach from NW, look SE along frontage |
| ST02 | 40 / 4 | 60 | 12.602587 | 102.105274 | Frontage NW third, look into site |
| ST03 | 100 / 4 | 60 | 12.602116 | 102.105549 | Frontage midpoint, look into site |
| ST04 | 160 / 4 | 60 | 12.601646 | 102.105824 | Frontage SE third, look into site |
| ST05 | 210 / 4 | 330 | 12.601254 | 102.106054 | Road approach from SE, look NW along frontage |
| ST06 | 95 / 25 | 60 | 12.602250 | 102.105694 | Plaza centre, look toward water/bridge |
| ST07 | 95 / 25 | 240 | 12.602250 | 102.105694 | Plaza centre, look back to road |
| ST08 | 150 / 48 | 60 | 12.601922 | 102.106130 | Bridge head, look along bridge |
| ST09 | 150 / 105 | 240 | 12.602179 | 102.106585 | **Bridge mid-span, look back at plaza [HERO]** |
| ST10 | 150 / 160 | 240 | 12.602427 | 102.107024 | **Far shore, look back at whole site [HERO]** |
| ST11 | 30 / 48 | 150 | 12.602863 | 102.105580 | NW waterfront edge, look SE along shoreline |
| ST12 | 170 / 48 | 330 | 12.601766 | 102.106221 | SE waterfront edge, look NW along shoreline |

> **Coordinate caveat.** These are *derived* by projecting the Pass-1 traced frame from the one
> given coordinate (assumed to be plaza centre). Treat them as navigation aids accurate to
> roughly ±10–20 m, not survey points. Adjust on arrival to the described viewpoint; the
> **description and bearing take priority over the decimal coordinate.**

**Shooting rules (mandatory for photo-match, §7):**
- Hold the camera at **1.60 m eye height**; keep the horizon level (no tilt up/down).
- Shoot each station at **horizontal ~65° FOV** (≈28 mm full-frame equivalent) — this is the
  lens the model camera will be matched to. Do **not** use ultra-wide or digital zoom.
- Record **GPS + compass bearing** in EXIF (enable location on the phone).
- Landscape orientation. One clean frame per station minimum; bracket 3 if lighting is harsh.
- Photograph **at the same time of day** across the set if possible; note the time.
- Include a person or vehicle in at least 3 frames for **human scale**.
- At ST09/ST10, capture both a normal frame **and** a wider context frame.

---

## 3. MEASUREMENTS

Record every value with units, method (tape / laser / estimate), and confidence.

| # | Item | Target | Why it matters |
|---|---|---|---|
| M1 | **Water surface level vs embankment crest** | ±0.1 m | Pass-1 guessed +97.80; drives bridge clearance & shoreline realism |
| M2 | Water level variation (tidal/seasonal) + date/time observed | note | Determines which level to model |
| M3 | Bridge total length end-to-end | ±0.5 m | Pass 1 approximated ~105 m from tracing |
| M4 | Bridge span count and individual span lengths | ±0.2 m | Only one 20.00 m span was labeled |
| M5 | Bridge deck width (verify 7.00) | ±0.05 m | Confirms the one certain dimension |
| M6 | Deck soffit level & clearance above water | ±0.1 m | Structural plausibility |
| M7 | Parapet/railing height, type, spacing | ±0.05 m | Highly visible in hero views |
| M8 | Approach ramp length & gradient (verify 10.00 / 3.8%) | ±0.2 m | |
| M9 | Parking bay width × depth; **total bay count** | exact | Pass 1 assumed 2.5 × 5.0 |
| M10 | Drive aisle width | ±0.1 m | |
| M11 | Kerb height & profile | ±0.02 m | |
| M12 | Buffer strip & walkway widths (verify 8.00) | ±0.1 m | |
| M13 | Revetment crest level (verify +100.25), slope angle, height, stone size | ±0.1 m | Shoreline realism |
| M14 | Tree: species, height, trunk dia, canopy dia, spacing, **count** | ±0.5 m | Pass-1 placeholders were a main visual failure |
| M15 | Light pole height, spacing, luminaire type | ±0.2 m | |
| M16 | Spot levels across plaza (min 6 points) | ±0.05 m | Confirm +99.45…+100.25 and 0.0/0.41% slopes |
| M17 | Highway carriageway + shoulder width, markings, guardrail | ±0.2 m | |
| M18 | Frontage length check (verify 107.08 + 91.28) | ±0.5 m | Validates the whole Pass-1 scale calibration |

**F. Material close-ups** (photograph flat-on, filling the frame, with a scale object):
paving surface & pattern, kerb, line-marking paint, revetment stone, bridge parapet, deck
surface, pole base, bench, ground cover, tree bark/canopy.

---

## 4. SATELLITE REQUIREMENTS

| Requirement | Specification |
|---|---|
| Resolution | **≤0.5 m/px, target ≤0.3 m/px** |
| Capture date | **Must be known and recorded**; prefer <24 months old |
| Coverage | Site + **≥300 m context** in all directions (must include the far shore & bridge landing) |
| Georeferencing | WGS84 (EPSG:4326) or **UTM Zone 48N (EPSG:32648)** with world file / GeoTIFF |
| Conditions | Cloud-free over the site, minimal shadow, water surface legible |
| View | **Nadir** required. Oblique/Bird's-Eye from all 4 cardinals = strongly desired |
| Format | GeoTIFF preferred; PNG/JPG acceptable **only with a documented world file or corner coords** |
| Extra | Historic imagery of 2+ dates to confirm water-level variation |

---

## 5. NAMING CONVENTION

```
LANA_P2_<TYPE>_<ID>_<BEARING>_<YYYYMMDD>_<NNN>.<ext>
```

- `TYPE` — `PHOTO` · `PANO` · `DETAIL` · `MEAS` · `SAT` · `REF` · `VID`
- `ID` — station (`ST01`…`ST12`), measurement code (`M03`), or subject (`revetment`)
- `BEARING` — 3-digit compass degrees (`060`), or `000` where not applicable
- `NNN` — 3-digit sequence

**Examples**
```
LANA_P2_PHOTO_ST09_240_20260722_001.jpg      hero, bridge mid-span
LANA_P2_PANO_ST06_000_20260722_001.jpg       plaza-centre panorama
LANA_P2_DETAIL_revetment_000_20260722_003.jpg
LANA_P2_MEAS_M03_000_20260722_001.csv        bridge length record
LANA_P2_SAT_nadir_000_20260722_001.tif
LANA_P2_REF_leo-approved_000_20260722_002.jpg
```

**Folders** (under `06-pass2-evidence/`): `photos/` · `panoramas/` · `details/` ·
`measurements/` · `satellite/` · `references/` · `EVIDENCE-LOG.csv`

**`EVIDENCE-LOG.csv` columns:**
`filename, type, station_or_code, bearing, lat, lon, datetime, device, method, confidence, notes`

---

## 6. MINIMUM EVIDENCE GATE

Modeling may **not** restart until **every** item below is true. This is a hard gate.

| # | Gate item | Threshold |
|---|---|---|
| G1 | Station coverage | **≥10 of 12** stations photographed to the §2 shooting rules |
| G2 | Hero views | **ST09 and ST10 both captured** — non-negotiable |
| G3 | Water level | **M1 measured** (not estimated) + date/time recorded |
| G4 | Bridge geometry | M3, M4, M5, M6, M7 all recorded |
| G5 | Parking | M9 (incl. exact bay count) + M10 recorded |
| G6 | Landscape | M14 recorded incl. species and count |
| G7 | Shoreline | M13 recorded |
| G8 | Scale validation | M18 confirms (or corrects) the 198.36 m frontage |
| G9 | Satellite | §4 imagery obtained with known date and resolution ≤0.5 m/px |
| G10 | Material set | **≥8 material close-ups** (§3-F) |
| G11 | References | **≥5 reference images approved by Leo** (D1) with written notes (D2) |
| G12 | Logging | All files named per §5 and entered in `EVIDENCE-LOG.csv` |

**Gate result is binary.** Partial evidence = gate not met = do not model.

---

## 7. FINAL VISUAL ACCEPTANCE CRITERIA

The Pass-2 model is accepted only if **all** of the following hold. Criterion **V1 is the
primary test** and is the thing Pass 1 had no answer to.

| # | Criterion | How it is judged |
|---|---|---|
| **V1** | **Photo-match overlay** | Render from **ST03, ST06, ST09, ST10** using the *same* position, bearing, 1.60 m eye height and ~65° FOV. Placed side-by-side (and 50% overlaid) with the real photo, the **silhouette, proportions and horizon must visibly align.** |
| V2 | Water reads as water | Correct measured level relative to the revetment crest; plausible surface, reflection, and shoreline contact |
| V3 | Vegetation is credible | Real tree massing/species character — **no placeholder cones or spheres**; correct canopy size, spacing, count |
| V4 | Materials read correctly | Paving, kerb, revetment stone, parapet, road surface all recognisable against the §3-F close-ups |
| V5 | Bridge is structurally plausible | Correct span rhythm, deck thickness, parapet, clearance; no floating or implausible members |
| V6 | Human scale present | People and/or vehicles at correct scale in every presentation view |
| V7 | Lighting is coherent | Sun position solved for 12.602250, 102.105694 at a stated date/time; shadows consistent across all views |
| V8 | Nothing invented | Every element traceable to evidence; anything approximate is tagged and disclosed |
| V9 | Reference-bar match | Meets the standard set by the ≥5 Leo-approved reference images (D1) |
| **V10** | **Leo's sign-off** | Explicit written acceptance. **This is the final and overriding criterion.** |

> Automated dimensional validation (as in Pass 1) is retained as a **regression check only**.
> Passing it confers no acceptance and must never again be reported as project success.

---

## 8. GO / NO-GO DECISION RULE

Evaluate **in order**, before any modeling effort is spent.

```
STEP 1  Is the Minimum Evidence Gate (§6, G1-G12) 100% met?
          NO  -> NO-GO. Acquire the missing items. Do not model.
          YES -> continue

STEP 2  Have the Visual Acceptance Criteria (§7) been agreed and signed by Leo
        IN ADVANCE, including the ≥5 reference images?
          NO  -> NO-GO. Agree the bar first. Do not model.
          YES -> continue

STEP 3  Do M1 (water level) and M3-M6 (bridge) remove the Pass-1 assumptions?
          NO  -> NO-GO. These were the two largest fidelity gaps.
          YES -> continue

STEP 4  Can V1 (photo-match) actually be performed — i.e. do we hold usable
        photos at ST03, ST06, ST09, ST10 with known bearing?
          NO  -> NO-GO. Without photo-match there is no objective visual test.
          YES -> **GO for Pass-2 modeling**
```

**Escalation rule.** If evidence gathering shows the required quality needs capability beyond
this pilot's scope (drone photogrammetry, a measured survey, or a bridge GA drawing that
cannot be obtained), **stop and report** — do not substitute invention. That substitution is
precisely what caused the Pass-1 rejection.

**Standing prohibition.** No modeling attempt may begin from the single aerial PDF alone.
Pass 1 is closed and rejected; the PDF is now supporting evidence only, never the sole source.

---

Signed,
Mason
Pilot: AI-First Architectural Visualization
