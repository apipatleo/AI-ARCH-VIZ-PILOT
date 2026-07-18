# CHECKPOINT — AI-First Architectural Visualization Pilot ("Lan A")

**Role:** Mason (temporary pilot role) · **Date:** 2026-07-18
**Workspace:** `C:\Users\Psiri\OneDrive\Desktop\AI-ARCH-VIZ-PILOT`
**Status:** Pilot closed. Technical pipeline **PASS** · Visual/business deliverable **NOT ACCEPTED**.

---

## 1. Pilot objective
Produce one *conceptual* SketchUp site model of a waterfront parking plaza ("ลานจอดรถ /
Lan A") from a single supplied PDF plan, geolocated, with clear tags/groups and four
discussion scenes — enough for a visual conversation, explicitly **not** for construction,
permitting, engineering, quantity takeoff, or surveying. Secondary objective that emerged:
prove an automated, self-validating generation pipeline.

## 2. Inputs and coordinates
- **Source:** `00-inputs/lanA.pdf` — a **single page = one 3484×4937 JPEG** (design plan drawn
  over satellite imagery). No vector geometry, no embedded text → every dimension read visually.
- **Coordinates:** `12.602250, 102.105694` (Highway 3146 frontage; Chanthaburi/Trat region, TH).
- **Scale:** calibrated ≈0.20 m/px from frontage 107.08 + 91.28 = 198.36 m; cross-checked
  against 34.00 m parking depth and 7.00 m bridge width.

## 3. v1 result and freeze diagnosis
`02-sketchup-versions/build_lanA_site.rb` generated a complete model **but left SketchUp
sluggish**. Diagnosed causes:
- **Follow-Me spheres** for tree canopies (one swept sphere per tree, ~40 trees).
- **Triple-nested groups per tree** (tree → trunk + canopy sub-groups).
- **~216 individual stall faces** floated 0.01 m above the parking slab → z-fighting on every
  redraw.
- Repeated `f.all_connected` / `ents.grep(Face)` scans and mid-build camera/`zoom_extents`
  redraws.
v1 was **preserved unchanged** and its saved model retained (`05-final/lanA_concept_v1.skp`).

## 4. v2 compatibility failure and patch
A lighter rewrite (`build_lanA_site_v2_light.rb`) first failed at scene creation with:

```
uninitialized constant Sketchup::Page::USE_CAMERA
```

**Root cause:** the flag is the top-level SketchUp constant `PAGE_USE_CAMERA`, not a namespaced
`Sketchup::Page::USE_CAMERA`. **Patch:**
- Replaced the constant; scene creation now uses the supported
  `model.pages.add(name, PAGE_USE_CAMERA)` (and `page.update(PAGE_USE_CAMERA)` for existing).
- Added rollback safety: the `rescue` path calls `model.abort_operation` when an operation is
  still active, so a failed run leaves no partial geometry.
The failed pre-patch script is preserved as
`build_lanA_site_v2_light.FAILED_scene_const.rb`.

## 5. Successful final v2 execution
The patched v2 ran to completion inside SketchUp (office PC, SketchUp 2026). It built the
light model with redraw disabled, auto-validated, auto-saved the native `.skp`, and auto-
exported the four scenes — no manual measuring, screenshotting, or Ruby debugging required.

## 6. Generated artifact locations
| Artifact | Path |
|---|---|
| Native model (v2 light) | `05-final/lanA_concept_v2_light.skp` |
| Native model (v1, retained) | `05-final/lanA_concept_v1.skp` |
| Automated validation report | `05-final/SKETCHUP-VALIDATION.txt` |
| Scene 1 — Elevated overview | `03-screenshots/native-sketchup-v2/1_overview.png` |
| Scene 2 — Main-road view | `03-screenshots/native-sketchup-v2/2_main_road.png` |
| Scene 3 — Waterfront view | `03-screenshots/native-sketchup-v2/3_waterfront.png` |
| Scene 4 — Bridge-approach view | `03-screenshots/native-sketchup-v2/4_bridge_approach.png` |
| Reconstruction previews (non-SketchUp) | `03-screenshots/reconstruction_plan.png`, `…_iso.png` |
| Source & assumption registers | `04-assumptions/*.md` |
| Pilot report | `05-final/REPORT.md` |

## 7. Automated validation result — 19/19 PASSED
From `05-final/SKETCHUP-VALIDATION.txt`:
- bridge width 7.00 = 7.00 ✔ · bridge span 20.00 = 20.00 ✔ · approach 10.00 = 10.00 ✔ ·
  parking depth 33.99 ≈ 34.00 ✔ (within 0.02 m tolerance)
- all 9 required tags present ✔ · all 4 required scenes present ✔
- model units = meters ✔ · geolocation present (lat 12.60225, lon 102.105694) ✔

**19/19 checks passed.** This confirms the *script and dimensions*, not visual quality.

## 8. Honest business-quality rejection
| Dimension | Verdict |
|---|---|
| Technical pipeline | **PASS** |
| Native SketchUp generation | **PASS** |
| Dimensional / script validation | **PASS (19/19)** |
| Visual quality | **FAIL** |
| Business usefulness | **FAIL** |
| **Pilot deliverable** | **NOT ACCEPTED** |

The generated model met every automated dimensional check but **did not meet Leo's usefulness
or presentation standard**. Procedural massing from a single aerial PDF does not produce a
visual that is credible or useful for discussion. This is recorded as a genuine rejection —
the visual deliverable was **not** accepted.

## 9. Reusable technical bricks
Carry these forward; they are proven:
- PDF-evidence workflow: raster extraction, region cropping/enlarging, dimension reading, and
  scale calibration from labelled dimensions (≈0.20 m/px method).
- Local `(a,b)` site frame from traced frontage/inward unit vectors → clean metric placement.
- **Self-validating generator pattern:** build → measure real geometry → PASS/FAIL report →
  auto-save → auto-export scenes → error file with rollback (`abort_operation`).
- Performance patterns for SketchUp: instanced low-poly components (no Follow-Me), edges-only
  markings, redraw disabled via `start_operation(name, true)`, flat group hierarchy.
- Correct scene API usage: `pages.add(name, PAGE_USE_CAMERA)`.

## 10. Future evidence requirements
Move to **evidence-driven reconstruction**, not procedural invention. Needed before a second
attempt:
- Higher-fidelity / vector source (DWG/DXF/SHP) or a sharper plan than one flattened JPEG.
- Ground photographs of the site (frontage, plaza, waterfront, bridge) for material and
  proportion truth.
- On-site or measured dimensions (bridge full length/spans, water level, kerb lines, bay count).
- Current satellite/aerial context at known date.
- **Visual acceptance references** — example images defining the quality bar Leo expects.

## 11. Exact restart objective for a second pilot
> Produce a **visually credible, presentation-grade** site visualization of the Lan A
> waterfront plaza at 12.602250, 102.105694, reconstructed from **real evidence** (satellite
> context + ground photographs + measurements + agreed visual reference images), reusing the
> validated automation bricks from this pilot. Success is judged on **visual acceptance by
> Leo**, not on automated dimensional checks alone. Do not resume procedural invention from the
> single aerial PDF.

---

Signed,
Mason
Pilot: AI-First Architectural Visualization
