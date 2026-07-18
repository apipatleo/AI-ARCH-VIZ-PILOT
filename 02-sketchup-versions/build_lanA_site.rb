# =============================================================================
#  build_lanA_site.rb
#  Conceptual SketchUp site model — "Lan A" waterfront parking plaza
#  Pilot: AI-First Architectural Visualization  (role: Mason)
#
#  HOW TO RUN
#    1. Open SketchUp (any 2020+ version; tested against the Ruby API in 2021+).
#    2. Window > Ruby Console.
#    3. load "C:/Users/Psiri/OneDrive/Desktop/AI-ARCH-VIZ-PILOT/02-sketchup-versions/build_lanA_site.rb"
#       (or File-drag this .rb onto the SketchUp window).
#    4. The model builds itself: tags, groups, geolocation, materials, 4 scenes.
#    5. File > Save As  ->  05-final/lanA_concept.skp
#    6. For the imagery basemap: Extensions/File > Geo-location > Add Location
#       (uses the lat/long already set below). Ruby cannot pull that imagery.
#
#  CONCEPTUAL MODEL ONLY — not for construction, permitting, engineering,
#  quantity takeoff, or surveying. Horizontal layout is traced from the PDF and
#  scaled from its dimensions; vertical values are ASSUMPTIONS unless noted as
#  read from the PDF (see the CONFIG block and 04-assumptions/).
# =============================================================================

module LanA
  # ------------------------------------------------------------------ CONFIG --
  # All distances in METRES. Edit freely — geometry regenerates from these.
  CFG = {
    # --- Geolocation (from the brief) ---
    lat:  12.602250,
    lon:  102.105694,
    north_angle: 0.0,          # model +Y (green axis) points geographic North

    # --- Site frame (local a,b axes derived from the traced plan) -------------
    #  a = distance ALONG the Highway-3146 frontage (SW->SE)
    #  b = distance INTO the site, perpendicular to the road (toward the water)
    #  Unit direction vectors in world XY (X=East, Y=North), from PDF tracing:
    dir_a: [0.498, -0.867],    # frontage direction
    dir_n: [0.867,  0.498],    # inward (toward water) direction
    frontage_len: 198.36,      # 107.08 + 91.28  (READ from PDF)

    # --- Vertical datum & elevations -----------------------------------------
    #  PDF-DOCUMENTED spot levels (metres, site datum):
    z_parking:    99.55,       # READ (slope ~0.0%)
    z_road_edge:  99.60,       # READ (+99.45..+99.75 range)
    z_landscape:  99.70,       # READ (approx of surface levels)
    z_embankment:100.25,       # READ "ระดับหลังเขื่อน" (top of embankment)
    #  ASSUMED levels (NOT in PDF):
    z_water:      97.80,       # ASSUMPTION — water surface level unknown
    bridge_rise:   1.60,       # ASSUMPTION — deck top ~ +101.2 mid-span
    slab_curb:     0.15,       # ASSUMPTION — paving/curb visual thickness
    pad_depth:     0.50,       # ASSUMPTION — base pad thickness (below grade)

    # --- Buffer / landscape widths (READ) ------------------------------------
    buffer_w:      8.00,       # landscape+walk strip along the highway
    park_depth:   34.00,       # parking field depth  (READ "34.00")
    water_band:    8.00,       # landscape band on the water side (READ "8.00")

    # --- Parking field extent along 'a' (traced, APPROX) ----------------------
    park_a0:      25.0,
    park_a1:     160.0,

    # --- Parking bay geometry (concept standard) -----------------------------
    stall_w:       2.50,       # ASSUMPTION — typical stall width
    stall_d:       5.00,       # ASSUMPTION — typical stall depth
    aisle_w:       6.00,       # ASSUMPTION — drive aisle width

    # --- Bridge BR-02 (READ width; length/height APPROX/ASSUMED) -------------
    bridge_w:      7.00,       # READ "7.00"
    bridge_a:    150.0,        # centreline position along 'a' (traced)
    bridge_b0:    50.0,        # starts at the water-side edge of the site
    bridge_len:  105.0,        # APPROX from tracing (single 20.00 span labeled)
    bridge_approach: 10.00,    # READ far-shore approach length

    # --- Trees / furniture (ASSUMPTIONS) -------------------------------------
    tree_trunk_h:  2.0,
    tree_canopy_r: 2.5,
    tree_canopy_h: 6.0,        # top of canopy above grade
    tree_spacing:  9.0,
    pole_h:        6.0,        # light pole height

    # --- Simplified surrounding context (APPROX massing) ---------------------
    context_bldg_h: 6.0,       # ASSUMPTION — buildings across the highway
  }

  # ------------------------------------------------------------------- TAGS ---
  TAGS = {
    "Existing Context"    => [150,150,150],
    "Proposed Roads"      => [ 90, 90, 95],
    "Proposed Parking"    => [110,110,115],
    "Pedestrian Areas"    => [200,190,160],
    "Landscape"           => [120,170,100],
    "Trees"               => [ 60,140, 60],
    "Site Furniture"      => [ 40, 40, 40],
    "Water"               => [ 70,120,170],
    "Approximate Elements"=> [220,120, 60],
  }

  # ----------------------------------------------------------------- HELPERS --
  def self.pt(a, b, z)
    da = CFG[:dir_a]; dn = CFG[:dir_n]
    x = a * da[0] + b * dn[0]
    y = a * da[1] + b * dn[1]
    Geom::Point3d.new(x.m, y.m, z.m)
  end

  # rectangle in (a,b) space at elevation z, optionally extruded up by h
  def self.slab(ents, a0, b0, a1, b1, z, h, mat, tag)
    f = ents.add_face(pt(a0,b0,z), pt(a1,b0,z), pt(a1,b1,z), pt(a0,b1,z))
    return nil unless f
    f.pushpull(h.m) if h && h != 0
    # colour & tag the whole connected geometry
    (f.all_connected).each do |e|
      e.material = mat if e.respond_to?(:material=) && (e.is_a?(Sketchup::Face))
      e.layer = tag if e.respond_to?(:layer=)
    end
    f
  end

  def self.sphere(ents, center, r, mat, tag)
    path    = ents.add_circle(center, [0,0,1], r.m, 12)
    profile = ents.add_circle(center, [1,0,0], r.m, 12)
    face    = ents.add_face(profile)
    face.followme(path)
    leftover = path.select { |e| e.valid? }
    ents.erase_entities(leftover) unless leftover.empty?
    ents.grep(Sketchup::Face).each { |f| f.material = mat; f.layer = tag }
  end

  def self.tree(parent_ents, a, b)
    grp = parent_ents.add_group
    base = pt(a, b, CFG[:z_landscape])
    # trunk (own sub-group so canopy colouring can't touch it)
    tg = grp.entities.add_group; te = tg.entities
    tr = te.add_circle(base, [0,0,1], 0.15.m, 8)
    tf = te.add_face(tr); tf.pushpull(-CFG[:tree_trunk_h].m)
    te.grep(Sketchup::Face).each { |f| f.material = [110,70,40]; f.layer = "Trees" }
    # canopy sphere in its own sub-group
    cg = grp.entities.add_group
    cz = CFG[:z_landscape] + CFG[:tree_canopy_h] - CFG[:tree_canopy_r]
    sphere(cg.entities, Geom::Point3d.new(base.x, base.y, cz.m), CFG[:tree_canopy_r], [70,150,70], "Trees")
    grp.layer = "Trees"
    grp.name  = "Tree"
    grp
  end

  def self.light_pole(parent_ents, a, b)
    grp = parent_ents.add_group
    e = grp.entities
    base = pt(a, b, CFG[:z_parking])
    c = e.add_circle(base, [0,0,1], 0.10.m, 6); f = e.add_face(c); f.pushpull(-CFG[:pole_h].m)
    head = Geom::Point3d.new(base.x, base.y, (CFG[:z_parking]+CFG[:pole_h]).m)
    hc = e.add_circle(head, [0,0,1], 0.35.m, 6); hf = e.add_face(hc); hf.pushpull(-0.25.m)
    e.grep(Sketchup::Face).each { |ff| ff.material = [50,50,55]; ff.layer = "Site Furniture" }
    grp.layer = "Site Furniture"; grp.name = "Light pole"; grp
  end

  # --------------------------------------------------------------- BUILDERS ---
  def self.build
    model = Sketchup.active_model
    model.start_operation("Build Lan A concept site", true)

    # tags + materials
    TAGS.each do |name, rgb|
      lyr = model.layers[name] || model.layers.add(name)
      m = model.materials[name] || model.materials.add(name)
      m.color = Sketchup::Color.new(*rgb)
      m.alpha = (name == "Water") ? 0.7 : 1.0
    end
    mat = ->(n){ model.materials[n] }

    root = model.entities

    # ---- 1. Base pad (approx parcel outline, traced) -----------------------
    pad = root.add_group; pad.name = "Site base pad"; pe = pad.entities
    parcel = [[0,0],[36,54],[104,30],[136,26],[168,-24],[148,-98],[130,-138],[100,-174]]
    zf = CFG[:z_parking]
    face = pe.add_face(parcel.map { |a,b| pt(a,b,zf) })
    face.pushpull(-CFG[:pad_depth].m) if face
    pe.grep(Sketchup::Face).each { |f| f.material = mat.("Landscape"); f.layer = "Approximate Elements" }
    pad.layer = "Approximate Elements"

    # ---- 2. Highway 3146 + frontage buffer ---------------------------------
    road = root.add_group; road.name = "Highway 3146 (context)"; re = road.entities
    slab(re, 0, -18, CFG[:frontage_len], -2, CFG[:z_road_edge], CFG[:slab_curb], mat.("Proposed Roads"), "Existing Context")
    road.layer = "Existing Context"

    buf = root.add_group; buf.name = "Frontage buffer (walk+planting)"; be = buf.entities
    slab(be, 0, 0, CFG[:frontage_len], CFG[:buffer_w], CFG[:z_landscape], CFG[:slab_curb], mat.("Pedestrian Areas"), "Pedestrian Areas")
    buf.layer = "Pedestrian Areas"

    # ---- 3. Parking field + individual bays ---------------------------------
    park = root.add_group; park.name = "Parking field"; pk = park.entities
    b_lo = CFG[:buffer_w]; b_hi = b_lo + CFG[:park_depth]
    slab(pk, CFG[:park_a0], b_lo, CFG[:park_a1], b_hi, CFG[:z_parking], CFG[:slab_curb], mat.("Proposed Parking"), "Proposed Parking")
    park.layer = "Proposed Parking"

    bays = root.add_group; bays.name = "Parking bays"; bg = bays.entities
    # four rows of stalls with two drive aisles: rows at b offsets below
    row_bs = [ b_lo, b_lo+CFG[:stall_d]+CFG[:aisle_w] ]        # module starts
    # build 2 modules back-to-back -> 4 stall rows
    stall_rows = []
    m0 = b_lo
    stall_rows << [m0, m0+CFG[:stall_d]]                                   # row A
    stall_rows << [m0+CFG[:stall_d]+CFG[:aisle_w], m0+2*CFG[:stall_d]+CFG[:aisle_w]]  # row B
    m1 = m0+2*CFG[:stall_d]+CFG[:aisle_w]
    stall_rows << [m1, m1+CFG[:stall_d]]                                   # row C
    stall_rows << [m1+CFG[:stall_d]+CFG[:aisle_w], m1+2*CFG[:stall_d]+CFG[:aisle_w]] # row D
    a = CFG[:park_a0] + 1.0
    while a + CFG[:stall_w] <= CFG[:park_a1] - 1.0
      stall_rows.each do |sb0, sb1|
        next if sb1 > b_hi
        f = bg.add_face(pt(a,sb0,CFG[:z_parking]+CFG[:slab_curb]+0.01),
                        pt(a+CFG[:stall_w],sb0,CFG[:z_parking]+CFG[:slab_curb]+0.01),
                        pt(a+CFG[:stall_w],sb1,CFG[:z_parking]+CFG[:slab_curb]+0.01),
                        pt(a,sb1,CFG[:z_parking]+CFG[:slab_curb]+0.01))
        if f
          f.material = [235,235,235]; f.layer = "Proposed Parking"
          f.edges.each { |ed| ed.layer = "Proposed Parking" }
        end
      end
      a += CFG[:stall_w]
    end
    bays.layer = "Proposed Parking"

    # ---- 4. Landscape bands + end blocks (with trees) -----------------------
    land = root.add_group; land.name = "Landscape areas"; le = land.entities
    # water-side band
    slab(le, CFG[:park_a0], b_hi, CFG[:park_a1], b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    # NW end block
    slab(le, 0, CFG[:buffer_w], CFG[:park_a0], b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    # SE end block
    slab(le, CFG[:park_a1], CFG[:buffer_w], CFG[:frontage_len], b_hi+CFG[:water_band], CFG[:z_landscape], CFG[:slab_curb], mat.("Landscape"), "Landscape")
    land.layer = "Landscape"

    # ---- 5. Water plane (approx) -------------------------------------------
    water = root.add_group; water.name = "Water (approx level)"; we = water.entities
    slab(we, -20, b_hi+CFG[:water_band], CFG[:frontage_len]+40, b_hi+CFG[:water_band]+180, CFG[:z_water], 0, mat.("Water"), "Water")
    water.layer = "Water"

    # ---- 6. Bridge BR-02 (approx) ------------------------------------------
    br = root.add_group; br.name = "Bridge BR-02"; bre = br.entities
    ac = CFG[:bridge_a]; hw = CFG[:bridge_w]/2.0
    b0 = CFG[:bridge_b0]; b1 = b0 + CFG[:bridge_len]
    zdeck = CFG[:z_parking] + CFG[:bridge_rise]
    # deck slab
    f = bre.add_face(pt(ac-hw,b0,zdeck), pt(ac+hw,b0,zdeck), pt(ac+hw,b1,zdeck), pt(ac-hw,b1,zdeck))
    f.pushpull(-0.5.m) if f
    # parapets
    [ac-hw, ac+hw].each do |aoff|
      pf = bre.add_face(pt(aoff-0.1,b0,zdeck), pt(aoff+0.1,b0,zdeck), pt(aoff+0.1,b1,zdeck), pt(aoff-0.1,b1,zdeck))
      pf.pushpull(1.1.m) if pf
    end
    bre.grep(Sketchup::Face).each { |ff| ff.material = mat.("Proposed Roads"); ff.layer = "Approximate Elements" }
    br.layer = "Approximate Elements"

    # ---- 7. Trees ----------------------------------------------------------
    trees = root.add_group; trees.name = "Trees"; te = trees.entities
    sp = CFG[:tree_spacing]
    # rows along buffer, water band, and end blocks
    a = 4.0
    while a < CFG[:frontage_len]
      tree(te, a, CFG[:buffer_w]-2.0)                       # buffer row
      tree(te, a, b_hi + CFG[:water_band] - 2.0) if a > CFG[:park_a0] && a < CFG[:park_a1]
      a += sp
    end
    # scatter in end blocks
    [ [8, 18], [18, 30], [8, 42] ].each { |a0,b0| tree(te, a0, b0) }
    [ [168,18],[178,30],[188,42] ].each { |a0,b0| tree(te, a0, b0) }
    trees.layer = "Trees"

    # ---- 8. Light poles + a few benches ------------------------------------
    furn = root.add_group; furn.name = "Site furniture"; fe = furn.entities
    a = CFG[:park_a0] + 10
    while a < CFG[:park_a1]
      light_pole(fe, a, b_lo + CFG[:stall_d] + CFG[:aisle_w]/2.0)
      a += 25
    end
    furn.layer = "Site Furniture"

    # ---- 9. Approximate surrounding context (across the highway) ------------
    ctx = root.add_group; ctx.name = "Context massing (approx)"; ce = ctx.entities
    [ [10,-45,25], [45,-42,30], [85,-48,28] ].each do |a0,b0,len|
      f = ce.add_face(pt(a0,b0,CFG[:z_road_edge]), pt(a0+len,b0,CFG[:z_road_edge]),
                      pt(a0+len,b0-18,CFG[:z_road_edge]), pt(a0,b0-18,CFG[:z_road_edge]))
      f.pushpull(CFG[:context_bldg_h].m) if f
    end
    ce.grep(Sketchup::Face).each { |ff| ff.material = mat.("Existing Context"); ff.layer = "Existing Context" }
    ctx.layer = "Existing Context"

    # ---- 10. Geolocation ---------------------------------------------------
    si = model.shadow_info
    si["Latitude"]  = CFG[:lat]
    si["Longitude"] = CFG[:lon]
    si["NorthAngle"] = CFG[:north_angle]
    model.set_attribute("LanA", "lat", CFG[:lat])
    model.set_attribute("LanA", "lon", CFG[:lon])
    model.set_attribute("LanA", "note", "Concept model. Horizontal traced from PDF; verticals assumed. Not for construction.")

    # ---- 11. Scenes --------------------------------------------------------
    build_scenes(model)

    model.commit_operation
    model.active_view.zoom_extents
    puts "Lan A concept model built. Save as 05-final/lanA_concept.skp, then add Geo-location imagery via the UI."
  end

  def self.cam(model, name, eye_ab_z, tgt_ab_z)
    ea, eb, ez = eye_ab_z; ta, tb, tz = tgt_ab_z
    eye = pt(ea, eb, ez); tgt = pt(ta, tb, tz)
    page = model.pages.add(name)
    page.use_camera = true
    cam = Sketchup::Camera.new(eye, tgt, Z_AXIS)
    model.active_view.camera = cam
    page.update(Sketchup::Page::USE_CAMERA)
    page
  end

  def self.build_scenes(model)
    # 1. Elevated overview (matches PDF orientation, looking down/NE)
    cam(model, "1 - Overview (PDF orientation)", [ -60, -120, 160 ], [ 120, 60, 99 ])
    # 2. From the main road looking into the site
    cam(model, "2 - From main road",             [ 80, -60, 105 ], [ 90, 40, 100 ])
    # 3. Toward the waterfront
    cam(model, "3 - Toward waterfront",          [ 60, 20, 104 ], [ 150, 120, 99 ])
    # 4. Along the road/bridge approach
    cam(model, "4 - Along bridge approach",      [ 150, 30, 104 ], [ 150, 150, 100 ])
  end
end

LanA.build
