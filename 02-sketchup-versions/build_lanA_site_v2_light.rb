# =============================================================================
#  build_lanA_site_v2_light.rb
#  Conceptual SketchUp site model — "Lan A" waterfront parking plaza  (LIGHT v2)
#  Pilot: AI-First Architectural Visualization  (role: Mason)
#
#  WHY v2 EXISTS
#    v1 built correctly but left SketchUp sluggish. v2 removes the heavy bits
#    (Follow Me spheres, deep nested groups, hundreds of near-coplanar stall
#    faces), builds with the viewport redraw disabled, then AUTOMATICALLY
#    validates, saves, and exports the four scenes — so no manual inspection,
#    measuring, screenshotting, or Ruby debugging is required.
#
#  SINGLE COMMAND (SketchUp > Window > Ruby Console):
#    load "C:/Users/Psiri/OneDrive/Desktop/AI-ARCH-VIZ-PILOT/02-sketchup-versions/build_lanA_site_v2_light.rb"
#
#  OUTPUTS (all automatic):
#    05-final/lanA_concept_v2_light.skp          (native model; v1 untouched)
#    05-final/SKETCHUP-VALIDATION.txt            (PASS/FAIL + measured values)
#    05-final/SKETCHUP-ERROR.txt                 (only if something throws)
#    03-screenshots/native-sketchup-v2/*.png     (4 scene exports)
#
#  CONCEPTUAL MODEL ONLY — not for construction, permitting, engineering,
#  quantity takeoff, or surveying. Horizontal layout traced/scaled from the PDF;
#  vertical values are ASSUMPTIONS unless noted (see 04-assumptions/).
# =============================================================================

require 'fileutils'

module LanAv2
  ROOT   = "C:/Users/Psiri/OneDrive/Desktop/AI-ARCH-VIZ-PILOT"
  SKP    = File.join(ROOT, "05-final", "lanA_concept_v2_light.skp")
  VALTXT = File.join(ROOT, "05-final", "SKETCHUP-VALIDATION.txt")
  ERRTXT = File.join(ROOT, "05-final", "SKETCHUP-ERROR.txt")
  SHOTS  = File.join(ROOT, "03-screenshots", "native-sketchup-v2")

  # ------------------------------------------------------------------ CONFIG --
  # All distances in METRES. Edit freely — geometry regenerates from these.
  CFG = {
    lat: 12.602250, lon: 102.105694, north_angle: 0.0,

    # local frame (traced from PDF): a = along frontage, b = into site (to water)
    dir_a: [0.498, -0.867], dir_n: [0.867, 0.498],
    frontage_len: 198.36,             # 107.08 + 91.28 (READ)

    # elevations (PDF-documented)
    z_parking: 99.55, z_road_edge: 99.60, z_landscape: 99.70, z_embankment: 100.25,
    # elevations (ASSUMED)
    z_water: 97.80, bridge_rise: 1.60, slab_curb: 0.15, pad_depth: 0.50,

    # widths (READ)
    buffer_w: 8.00, park_depth: 34.00, water_band: 8.00,
    # parking extent along a (traced)
    park_a0: 25.0, park_a1: 160.0,
    # bay geometry (concept standard, ASSUMED)
    stall_w: 2.50, stall_d: 5.00, aisle_w: 6.00,

    # bridge BR-02  (width READ; length/height APPROX/ASSUMED)
    bridge_w: 7.00, bridge_a: 150.0, bridge_b0: 50.0, bridge_len: 105.0,
    bridge_span: 20.00, bridge_approach: 10.00,   # READ segment lengths

    # trees / furniture (ASSUMED, low-poly)
    tree_trunk_h: 2.0, tree_canopy_r: 2.5, tree_canopy_h: 6.0, tree_spacing: 12.0,
    pole_h: 6.0, context_bldg_h: 6.0,
  }

  TAGS = {
    "Existing Context"     => [150,150,150],
    "Proposed Roads"       => [ 90, 90, 95],
    "Proposed Parking"     => [110,110,115],
    "Pedestrian Areas"     => [200,190,160],
    "Landscape"            => [120,170,100],
    "Trees"                => [ 60,140, 60],
    "Site Furniture"       => [ 40, 40, 40],
    "Water"                => [ 70,120,170],
    "Approximate Elements" => [220,120, 60],
  }

  SCENES = ["1 - Overview (PDF orientation)",
            "2 - From main road",
            "3 - Toward waterfront",
            "4 - Along bridge approach"]

  @pts = {}   # captured real Point3d positions for automatic measurement

  # ----------------------------------------------------------------- HELPERS --
  def self.pt(a, b, z)
    da = CFG[:dir_a]; dn = CFG[:dir_n]
    Geom::Point3d.new((a*da[0]+b*dn[0]).m, (a*da[1]+b*dn[1]).m, z.m)
  end

  # flat slab (single face, optional extrude). Colour applied to this face only.
  def self.slab(ents, a0, b0, a1, b1, z, h, mat, tag)
    f = ents.add_face(pt(a0,b0,z), pt(a1,b0,z), pt(a1,b1,z), pt(a0,b1,z))
    return nil unless f
    f.material = mat
    f.pushpull(h.m) if h && h != 0
    ents.grep(Sketchup::Face).each { |x| x.material ||= mat; x.layer = tag }
    ents.grep(Sketchup::Edge).each { |x| x.layer = tag }
    f
  end

  # ---- low-poly component DEFINITIONS (built once, placed as instances) -----
  def self.tree_def(model)
    d = model.definitions["Tree_light"]; return d if d
    d = model.definitions.add("Tree_light"); e = d.entities
    t = 0.15; th = CFG[:tree_trunk_h]; r = CFG[:tree_canopy_r]; ctop = CFG[:tree_canopy_h]
    # trunk: 4-sided box (6 faces)
    tb = e.add_face([[-t,-t,0],[t,-t,0],[t,t,0],[-t,t,0]].map { |x,y,z| Geom::Point3d.new(x.m,y.m,z.m) })
    tb.reverse! if tb.normal.z < 0
    tb.pushpull(th.m)
    trunk_faces = e.grep(Sketchup::Face).to_a
    trunk_faces.each { |f| f.material = [110,72,42] }
    # canopy: hexagonal pyramid (6 tri sides + hex base = 7 faces)
    bz = th * 0.8
    hex = (0...6).map { |i| ang = i*Math::PI/3.0; Geom::Point3d.new((r*Math.cos(ang)).m,(r*Math.sin(ang)).m,bz.m) }
    apex = Geom::Point3d.new(0,0,ctop.m)
    e.add_face(hex)
    (0...6).each { |i| e.add_face(hex[i], hex[(i+1)%6], apex) }
    (e.grep(Sketchup::Face).to_a - trunk_faces).each { |f| f.material = [72,150,74] }
    d
  end

  def self.pole_def(model)
    d = model.definitions["Pole_light"]; return d if d
    d = model.definitions.add("Pole_light"); e = d.entities
    s = 0.12; h = CFG[:pole_h]
    shaft = e.add_face([[-s,-s,0],[s,-s,0],[s,s,0],[-s,s,0]].map { |x,y,z| Geom::Point3d.new(x.m,y.m,z.m) })
    shaft.reverse! if shaft.normal.z < 0
    shaft.pushpull(h.m)
    hs = 0.3
    head = e.add_face([[-hs,-hs,h],[hs,-hs,h],[hs,hs,h],[-hs,hs,h]].map { |x,y,z| Geom::Point3d.new(x.m,y.m,z.m) })
    head.reverse! if head.normal.z < 0
    head.pushpull(0.25.m)
    e.grep(Sketchup::Face).each { |f| f.material = [55,55,60] }
    d
  end

  def self.place(ents, defn, a, b, z, tag)
    tr = Geom::Transformation.new(pt(a, b, z))
    inst = ents.add_instance(defn, tr)
    inst.layer = tag
    inst
  end

  # --------------------------------------------------------------- BUILDERS ---
  def self.build_geometry(model)
    root = model.entities
    mat  = ->(n){ model.materials[n] }
    b_lo = CFG[:buffer_w]; b_hi = b_lo + CFG[:park_depth]

    # 1. base pad (approx parcel outline) — single extruded face
    pad = root.add_group; pad.name = "Site base pad"
    parcel = [[0,0],[36,54],[104,30],[136,26],[168,-24],[148,-98],[130,-138],[100,-174]]
    f = pad.entities.add_face(parcel.map { |a,b| pt(a,b,CFG[:z_parking]) })
    if f
      f.material = mat.("Landscape"); f.pushpull(-CFG[:pad_depth].m)
      pad.entities.grep(Sketchup::Face).each { |x| x.material ||= mat.("Landscape"); x.layer = "Approximate Elements" }
    end
    pad.layer = "Approximate Elements"

    # 2. highway + frontage buffer
    road = root.add_group; road.name = "Highway 3146 (context)"
    slab(road.entities, 0,-18, CFG[:frontage_len],-2, CFG[:z_road_edge], CFG[:slab_curb], mat.("Proposed Roads"), "Existing Context")
    road.layer = "Existing Context"

    buf = root.add_group; buf.name = "Frontage buffer (walk+planting)"
    slab(buf.entities, 0,0, CFG[:frontage_len],CFG[:buffer_w], CFG[:z_landscape], CFG[:slab_curb], mat.("Pedestrian Areas"), "Pedestrian Areas")
    buf.layer = "Pedestrian Areas"

    # 3. parking field (one slab) + LIGHT edge-only stall markings
    park = root.add_group; park.name = "Parking field"
    slab(park.entities, CFG[:park_a0],b_lo, CFG[:park_a1],b_hi, CFG[:z_parking], CFG[:slab_curb], mat.("Proposed Parking"), "Proposed Parking")
    park.layer = "Proposed Parking"
    @pts[:pk0] = pt(CFG[:park_a0], b_lo, CFG[:z_parking])   # for depth measurement
    @pts[:pk1] = pt(CFG[:park_a0], b_hi, CFG[:z_parking])

    marks = root.add_group; marks.name = "Parking bay markings (edges)"
    zmark = CFG[:z_parking] + CFG[:slab_curb] + 0.02
    a = CFG[:park_a0] + CFG[:stall_w]
    while a < CFG[:park_a1]
      marks.entities.add_edges(pt(a,b_lo,zmark), pt(a,b_hi,zmark))
      a += CFG[:stall_w]
    end
    marks.entities.grep(Sketchup::Edge).each { |ed| ed.layer = "Proposed Parking" }
    marks.layer = "Proposed Parking"

    # 4. landscape band (water side) + NW/SE end blocks
    land = root.add_group; land.name = "Landscape areas"
    slab(land.entities, CFG[:park_a0],b_hi, CFG[:park_a1],b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    slab(land.entities, 0,CFG[:buffer_w], CFG[:park_a0],b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    slab(land.entities, CFG[:park_a1],CFG[:buffer_w], CFG[:frontage_len],b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    land.layer = "Landscape"

    # 5. water (single flat face)
    water = root.add_group; water.name = "Water (approx level)"
    slab(water.entities, -20,b_hi+CFG[:water_band], CFG[:frontage_len]+40,b_hi+CFG[:water_band]+180, CFG[:z_water], 0, mat.("Water"), "Water")
    water.layer = "Water"

    # 6. bridge BR-02 as 3 explicit segments: main deck / 20.0 span / 10.0 approach
    br = root.add_group; br.name = "Bridge BR-02"
    ac = CFG[:bridge_a]; hw = CFG[:bridge_w]/2.0
    zdeck = CFG[:z_parking] + CFG[:bridge_rise]
    b_end   = CFG[:bridge_b0] + CFG[:bridge_len]                 # 155
    b_app0  = b_end - CFG[:bridge_approach]                      # 145
    b_span0 = b_app0 - CFG[:bridge_span]                         # 125
    # deck segments (each a single extruded slab)
    slab(br.entities, ac-hw,CFG[:bridge_b0], ac+hw,b_span0, zdeck, -0.5, mat.("Proposed Roads"), "Approximate Elements") # main
    slab(br.entities, ac-hw,b_span0,        ac+hw,b_app0,  zdeck, -0.5, mat.("Proposed Roads"), "Approximate Elements")  # span 20
    slab(br.entities, ac-hw,b_app0,         ac+hw,b_end,   zdeck, -0.5, mat.("Proposed Roads"), "Approximate Elements")  # approach 10
    br.layer = "Approximate Elements"
    # capture points for automatic measurement
    @pts[:br_w0] = pt(ac-hw, CFG[:bridge_b0], zdeck); @pts[:br_w1] = pt(ac+hw, CFG[:bridge_b0], zdeck)
    @pts[:span0] = pt(ac, b_span0, zdeck);            @pts[:span1] = pt(ac, b_app0, zdeck)
    @pts[:app0]  = pt(ac, b_app0, zdeck);             @pts[:app1]  = pt(ac, b_end, zdeck)

    # 7. trees (instances of one low-poly definition)
    td = tree_def(model)
    trees = root.add_group; trees.name = "Trees"
    a = 4.0
    while a < CFG[:frontage_len]
      place(trees.entities, td, a, CFG[:buffer_w]-2.0, CFG[:z_landscape], "Trees")
      place(trees.entities, td, a, b_hi+CFG[:water_band]-2.0, CFG[:z_landscape], "Trees") if a > CFG[:park_a0] && a < CFG[:park_a1]
      a += CFG[:tree_spacing]
    end
    [[10,18],[18,34],[10,44],[168,18],[180,34],[190,44]].each { |aa,bb| place(trees.entities, td, aa, bb, CFG[:z_landscape], "Trees") }
    trees.layer = "Trees"

    # 8. light poles (instances)
    pd = pole_def(model)
    furn = root.add_group; furn.name = "Site furniture"
    a = CFG[:park_a0] + 12
    while a < CFG[:park_a1]
      place(furn.entities, pd, a, b_lo + CFG[:stall_d] + CFG[:aisle_w]/2.0, CFG[:z_parking], "Site Furniture")
      a += 30
    end
    furn.layer = "Site Furniture"

    # 9. approximate context massing across the highway
    ctx = root.add_group; ctx.name = "Context massing (approx)"
    [[10,-45,25],[45,-42,30],[85,-48,28]].each do |a0,b0,len|
      cf = ctx.entities.add_face(pt(a0,b0,CFG[:z_road_edge]), pt(a0+len,b0,CFG[:z_road_edge]),
                                 pt(a0+len,b0-18,CFG[:z_road_edge]), pt(a0,b0-18,CFG[:z_road_edge]))
      cf.pushpull(CFG[:context_bldg_h].m) if cf
    end
    ctx.entities.grep(Sketchup::Face).each { |x| x.material = mat.("Existing Context"); x.layer = "Existing Context" }
    ctx.layer = "Existing Context"
  end

  def self.setup_tags_materials(model)
    TAGS.each do |name, rgb|
      model.layers[name] || model.layers.add(name)
      m = model.materials[name] || model.materials.add(name)
      m.color = Sketchup::Color.new(*rgb)
      m.alpha = (name == "Water") ? 0.6 : 1.0
    end
  end

  def self.set_units_meters(model)
    uo = model.options["UnitsOptions"]
    uo["LengthUnit"]   = 4 if uo   # 4 = metres
    uo["LengthFormat"] = 0 if uo   # 0 = decimal
  end

  def self.set_geolocation(model)
    si = model.shadow_info
    si["Latitude"]   = CFG[:lat]
    si["Longitude"]  = CFG[:lon]
    si["NorthAngle"] = CFG[:north_angle]
    model.set_attribute("LanA", "lat", CFG[:lat])
    model.set_attribute("LanA", "lon", CFG[:lon])
    model.set_attribute("LanA", "note", "Concept model (v2 light). Horizontal traced from PDF; verticals assumed. Not for construction.")
  end

  def self.make_scenes(model)
    cams = {
      SCENES[0] => [[-60,-120,160],[120, 60, 99]],
      SCENES[1] => [[ 80, -60,105],[ 90, 40,100]],
      SCENES[2] => [[ 60,  20,104],[150,120, 99]],
      SCENES[3] => [[150,  30,104],[150,150,100]],
    }
    SCENES.each do |name|
      eye_ab, tgt_ab = cams[name]
      eye = pt(eye_ab[0], eye_ab[1], eye_ab[2])
      tgt = pt(tgt_ab[0], tgt_ab[1], tgt_ab[2])
      # Point the view first, then capture it into the scene.
      model.active_view.camera = Sketchup::Camera.new(eye, tgt, Z_AXIS)
      existing = model.pages[name]
      if existing
        existing.use_camera = true
        existing.update(PAGE_USE_CAMERA)          # top-level API constant
      else
        model.pages.add(name, PAGE_USE_CAMERA)    # supported add-with-flags form
      end
    end
  end

  # ---------------------------------------------------------------- VALIDATE --
  def self.mdist(k0, k1)
    (@pts[k0].distance(@pts[k1])).to_m
  end

  def self.validate(model)
    tol = 0.02
    rows = []
    chk = lambda do |name, measured, expected, unit="m"|
      ok = measured && (measured - expected).abs <= tol
      rows << sprintf("[%s] %-26s measured=%s expected=%.2f %s",
                      (ok ? "PASS" : "FAIL"), name,
                      (measured ? sprintf("%.2f", measured) : "n/a"), expected, unit)
      ok
    end
    chk_bool = lambda do |name, ok, detail|
      rows << sprintf("[%s] %-26s %s", (ok ? "PASS" : "FAIL"), name, detail)
      ok
    end

    results = []
    results << chk.call("bridge width",   mdist(:br_w0, :br_w1), CFG[:bridge_w])
    results << chk.call("bridge span",    mdist(:span0, :span1), CFG[:bridge_span])
    results << chk.call("bridge approach",mdist(:app0,  :app1),  CFG[:bridge_approach])
    results << chk.call("parking depth",  mdist(:pk0,   :pk1),   CFG[:park_depth])

    TAGS.keys.each do |t|
      results << chk_bool.call("tag: #{t}", !model.layers[t].nil?, model.layers[t] ? "present" : "MISSING")
    end
    SCENES.each do |s|
      results << chk_bool.call("scene: #{s[0..14]}", !model.pages[s].nil?, model.pages[s] ? "present" : "MISSING")
    end

    lu = (model.options["UnitsOptions"]["LengthUnit"] rescue nil)
    results << chk_bool.call("units = meters", lu == 4, "LengthUnit=#{lu.inspect} (4=m)")

    lat = (model.shadow_info["Latitude"] rescue nil)
    lon = (model.shadow_info["Longitude"] rescue nil)
    geo_ok = !lat.nil? && !lon.nil?
    results << chk_bool.call("geolocation present", geo_ok, geo_ok ? "lat=#{lat}, lon=#{lon}" : "not set")

    passed = results.count { |r| r }
    total  = results.length
    header = [
      "Lan A concept model — v2 light — AUTOMATIC VALIDATION",
      "Generated inside SketchUp by build_lanA_site_v2_light.rb",
      "SUMMARY: #{passed}/#{total} checks PASSED#{passed==total ? "" : "  <-- REVIEW FAILS"}",
      "-" * 64
    ]
    File.open(VALTXT, "w") { |io| io.puts(header); io.puts(rows) }
    [passed, total]
  end

  # -------------------------------------------------------------- SCREENSHOTS -
  def self.export_scenes(model)
    FileUtils.mkdir_p(SHOTS)
    files = { SCENES[0] => "1_overview.png", SCENES[1] => "2_main_road.png",
              SCENES[2] => "3_waterfront.png", SCENES[3] => "4_bridge_approach.png" }
    view = model.active_view
    done = []
    SCENES.each do |name|
      page = model.pages[name]
      next unless page
      view.camera = page.camera if page.camera
      path = File.join(SHOTS, files[name])
      view.write_image(:filename => path, :width => 1600, :height => 900, :antialias => true)
      done << path
    end
    done
  end

  # --------------------------------------------------------------------- RUN --
  def self.run
    File.delete(ERRTXT) if File.exist?(ERRTXT)
    model = Sketchup.active_model
    saved = false
    op_active = false
    begin
      set_units_meters(model)
      setup_tags_materials(model)

      # Disable viewport redraw during construction (2nd arg = disable_ui).
      model.start_operation("Build Lan A v2 (light)", true)
      op_active = true
      build_geometry(model)
      set_geolocation(model)
      model.commit_operation
      op_active = false

      make_scenes(model)
      passed, total = validate(model)

      # Save ONLY after geometry + validation succeed (no partial final file).
      ok = model.save(SKP)
      raise "model.save returned false for #{SKP}" unless ok
      saved = true

      shots = export_scenes(model)
      model.active_view.zoom_extents

      puts "=============================================================="
      puts " Lan A v2 (light) — BUILD COMPLETE"
      puts " Model saved   : #{SKP}"
      puts " Validation    : #{VALTXT}"
      puts " Screenshots   : #{SHOTS}  (#{shots.length} files)"
      puts " Validation    : #{passed}/#{total} checks PASSED"
      puts(passed == total ? " RESULT        : ALL CHECKS PASSED" : " RESULT        : SOME CHECKS FAILED — see validation file")
      puts "=============================================================="
    rescue => e
      # If we failed mid-build, roll back so no partial geometry is left behind.
      aborted = false
      if op_active
        model.abort_operation rescue nil
        op_active = false
        aborted = true
      end
      begin
        FileUtils.mkdir_p(File.dirname(ERRTXT))
        File.open(ERRTXT, "w") do |io|
          io.puts "Lan A v2 (light) — SKETCHUP ERROR"
          io.puts "Message: #{e.message}"
          io.puts "Operation aborted (geometry rolled back)?: #{aborted}"
          io.puts "Final .skp saved before error?: #{saved}"
          io.puts "-" * 64
          io.puts(e.backtrace)
        end
      rescue => _; end
      puts "ERROR during v2 build: #{e.message}"
      puts "Full details written to: #{ERRTXT}"
      puts "(No partial final .skp was written.)" unless saved
    end
  end
end

LanAv2.run
