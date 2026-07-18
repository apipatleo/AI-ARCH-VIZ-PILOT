# Source & Assumption Register — Lan A concept site model

**Pilot: AI-First Architectural Visualization · role: Mason · 2026-07-18**

## A. Authoritative sources used
| # | Source | Used for | Confidence |
|---|--------|----------|-----------|
| S1 | `00-inputs/lanA.pdf` (single page = one 3484×4937 JPEG, plan over satellite) | Horizontal layout, parking, roads, bridge, landscape, dims, spot elevations | Primary authority |
| S2 | Site coordinates 12.602250, 102.105694 | Geolocation, orientation, north | Given by brief |
| S3 | Satellite basemap **embedded in the PDF** | Surrounding context (shoreline, opposite shore, buildings across road) | Supporting, approximate |
| S4 | Google Street View | **Not retrieved this session** (see missing-info register) | n/a |

The PDF contains **no vector geometry and no embedded text** — every value below was read
visually from the raster and is therefore subject to raster-reading tolerance.

## B. Scale calibration
- Highway frontage **107.08 + 91.28 = 198.36 m** (READ) spans ≈994 px on the 150-dpi render
  → **≈0.20 m/px**. Cross-checked against the 34.00 m parking width and 7.00 m bridge width. Consistent.

## C. Dimensions READ from the PDF (used for scale/geometry)
| Item | Value (m) | Confidence |
|------|-----------|-----------|
| Frontage segment 1 / 2 | 107.08 / 91.28 | High |
| Frontage buffer / walk strip | 8.00 | High |
| Parking field depth | 34.00 | High |
| Water-side landscape band | 8.00 | High |
| Bridge BR-02 width | 7.00 | High |
| Bridge span (one span labeled) | 20.00 | High |
| Bridge far-shore "Approach" | 10.00 | High |
| Assorted plan dims | 3.00, 3.50, 5.00, 12.00, 17.00, 27.00 | Medium |
| Area callouts (ตร.ม./m²) | 331, 351, 403, 771 | Medium (informational, not driving geometry) |

## D. Spot ELEVATIONS read from the PDF (site datum, metres)
| Level | Value | Meaning |
|-------|-------|---------|
| Parking / plaza surface | +99.55 | slope 0.0 % (flat) |
| Road / edge levels | +99.45 … +99.75 | frontage & road surface |
| Landscape surfaces | ~+99.70 | approx of read levels |
| Top of embankment (ระดับหลังเขื่อน) | +100.25 | revetment crest |
| Parking cross-slope | 0.41 % | READ |
| Bridge slope | 3.8 % | READ |

## E. ASSUMPTIONS (NOT in the PDF — do not present as documented)
| Assumption | Value | Basis |
|------------|-------|-------|
| Water surface level | +97.80 | conservative, ~2.5 m below embankment crest |
| Bridge deck rise / thickness | +1.60 / 0.50 m | clearance guess; single span only was dimensioned |
| Bridge total length | ≈105 m | traced proportion (only one 20.00 span labeled) |
| Paving/curb visual thickness | 0.15 m | modelling convention |
| Base pad depth | 0.50 m | modelling convention |
| Stall size / aisle | 2.5 × 5.0 / 6.0 m | typical concept standard |
| Tree canopy / height / spacing | r2.5 / 6.0 m / 9.0 m | generic ornamental tree |
| Light pole height | 6.0 m | generic |
| Context building heights | 6.0 m | generic massing across the highway |
| North = model +Y | north-up | satellite convention; verify on Add Location |
| Parcel & shoreline outline | traced polyline | tagged **Approximate Elements** |

## F. What is modelled as APPROXIMATE (tagged accordingly)
Parcel outline, shoreline/revetment, water extent & level, bridge length/height,
surrounding context massing. All placed under the **Approximate Elements** tag or noted
in group names.

## G. Elements NOT invented
No architectural building appears in the PDF; **none was added.** Only site works
(parking, roads, bridge, landscape, furniture) plus clearly-labelled approximate context.
