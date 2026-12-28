circuit_connector_definitions["angels-nutrient-extractor"] =
  circuit_connector_definitions.create_vector(universal_connector_template, {
    {
      variation = 4,
      main_offset = util.by_pixel(-4.375, -13.625),
      shadow_offset = util.by_pixel(-4.375, -13.625),
      show_shadow = true,
    },
    {
      variation = 4,
      main_offset = util.by_pixel(-4.375, -13.625),
      shadow_offset = util.by_pixel(-4.375, -13.625),
      show_shadow = true,
    },
    {
      variation = 4,
      main_offset = util.by_pixel(-4.375, -13.625),
      shadow_offset = util.by_pixel(-4.375, -13.625),
      show_shadow = true,
    },
    {
      variation = 4,
      main_offset = util.by_pixel(-4.375, -13.625),
      shadow_offset = util.by_pixel(-4.375, -13.625),
      show_shadow = true,
    },
  })

local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  {
    type = "item",
    name = "angels-nutrient-extractor",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/nutrient-extractor.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-buildings-vegetabilis-b",
    order = "d",
    place_result = "angels-nutrient-extractor",
    stack_size = 10,
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
  },
  {
    type = "assembling-machine",
    name = "angels-nutrient-extractor",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/nutrient-extractor.png",
    icon_size = 32,
    flags = { "placeable-neutral", "player-creation" },
    minable = { mining_time = 0.2, result = "angels-nutrient-extractor" },
    max_health = 300,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = { { -1.4, -1.4 }, { 1.4, 1.4 } },
    selection_box = { { -1.5, -1.5 }, { 1.5, 1.5 } },
    drawing_box_vertical_extension = 0.5,
    fast_replaceable_group = "angels-nutrient-extractor",
    module_slots = 2,
    allowed_effects = { "consumption", "speed", "productivity", "pollution" },
    crafting_categories = { "angels-nutrient-extractor" },
    crafting_speed = 1,
    energy_source = {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 0.03 * 60 },
    },
    energy_usage = "150kW",
    circuit_connector = circuit_connector_definitions["angels-nutrient-extractor"],
    circuit_wire_max_distance = default_circuit_wire_max_distance,
    graphics_set = {
      animation = {
        filename = "__angelsbioprocessinggraphics__/graphics/entity/nutrient-extractor/nutrient-extractor.png",
        width = 160,
        height = 160,
        line_length = 5,
        frame_count = 25,
        shift = { 0, 0 },
        animation_speed = 0.5,
      },
    },
    impact_category = "metal",
    working_sound = {
      sound = { filename = "__base__/sound/chemical-plant.ogg" },
      idle_sound = { filename = "__base__/sound/idle1.ogg", volume = 0.6 },
    },
    fluid_boxes = {
      {
        production_type = "output",
        pipe_covers = pipecoverspictures(),
        volume = 100,
        pipe_connections = { { flow_direction = "output", position = { 0, 1 }, direction = defines.direction.south } },
      },
    },
  },
})
