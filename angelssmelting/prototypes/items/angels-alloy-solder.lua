local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  -- SOLDER SMELTING INTERMEDIATE
  -- SOLDER SMELTING RESULTS
  -- SOLDER CASTING INTERMEDIATE
  {
    type = "fluid",
    name = "angels-liquid-molten-solder",
    icon = "__angelssmeltinggraphics__/graphics/icons/molten-solder.png",
    icon_size = 64,
    subgroup = "angels-solder-casting",
    order = "b",
    default_temperature = 200,
    heat_capacity = "0kJ",
    base_color = { r = 106 / 255, g = 138 / 255, b = 129 / 255 },
    flow_color = { r = 106 / 255, g = 138 / 255, b = 129 / 255 },
    max_temperature = 200,
    auto_barrel = false,
    draw_as_glow = true,
  },
  {
    type = "item",
    name = "angels-roll-solder",
    icon = "__angelssmeltinggraphics__/graphics/icons/roll-solder.png",
    icon_size = 32,
    subgroup = "angels-solder-casting",
    order = "c",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
  -- SOLDER CASTING RESULT
  {
    type = "item",
    name = "angels-solder",
    icon = "__angelssmeltinggraphics__/graphics/icons/solder.png",
    icon_size = 32,
    subgroup = "angels-solder-casting",
    order = "d",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
})
