circuit_connector_definitions["angels-seed-extractor"] =
  circuit_connector_definitions.create_vector(universal_connector_template, {
    {
      variation = 5,
      main_offset = util.by_pixel(25.5, 33.125),
      shadow_offset = util.by_pixel(25.5, 33.125),
      show_shadow = true,
    },
    {
      variation = 5,
      main_offset = util.by_pixel(25.5, 33.125),
      shadow_offset = util.by_pixel(25.5, 33.125),
      show_shadow = true,
    },
    {
      variation = 5,
      main_offset = util.by_pixel(25.5, 33.125),
      shadow_offset = util.by_pixel(25.5, 33.125),
      show_shadow = true,
    },
    {
      variation = 5,
      main_offset = util.by_pixel(25.5, 33.125),
      shadow_offset = util.by_pixel(25.5, 33.125),
      show_shadow = true,
    },
  })

local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  {
    type = "item",
    name = "angels-seed-extractor",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/seed-extractor.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-buildings-vegetabilis-b",
    order = "a",
    place_result = "angels-seed-extractor",
    stack_size = 10,
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
  },
  {
    type = "assembling-machine",
    name = "angels-seed-extractor",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/seed-extractor.png",
    icon_size = 32,
    flags = { "placeable-neutral", "player-creation" },
    minable = { mining_time = 0.2, result = "angels-seed-extractor" },
    max_health = 300,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = { { -1.4, -1.4 }, { 1.4, 1.4 } },
    selection_box = { { -1.5, -1.5 }, { 1.5, 1.5 } },
    drawing_box_vertical_extension = 1,
    fast_replaceable_group = "angels-seed-extractor",
    module_slots = 2,
    allowed_effects = { "consumption", "speed", "productivity", "pollution" },
    crafting_categories = { "angels-seed-extractor" },
    crafting_speed = 0.75,
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 0.03 * 60 },
    },
    energy_usage = "150kW",
    circuit_connector = circuit_connector_definitions["angels-seed-extractor"],
    circuit_wire_max_distance = default_circuit_wire_max_distance,
    graphics_set = {
      animation = {
        filename = "__angelsbioprocessinggraphics__/graphics/entity/seed-extractor/seed-extractor.png",
        width = 160,
        height = 160,
        frame_count = 25,
        line_length = 5,
        shift = { 0, 0 },
        animation_speed = 0.5,
      },
    },
    impact_category = "metal",
    repair_sound = { filename = "__base__/sound/manual-repair-simple.ogg" },
    open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
    close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
  },
})
