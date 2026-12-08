local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  -- ORE
  -- SMELTING INTERMEDIATE
  -- SMELTING RESULTS
  {
    type = "item",
    name = "angels-solid-glass-mixture",
    icon = "__angelssmeltinggraphics__/graphics/icons/glass-mixture.png",
    icon_size = 32,
    subgroup = "angels-glass",
    order = "a",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  -- CASTING INTERMEDIATE
  {
    type = "fluid",
    name = "angels-liquid-molten-glass",
    icon = "__angelssmeltinggraphics__/graphics/icons/molten-glass.png",
    icon_size = 64,
    subgroup = "angels-glass-casting",
    order = "b",
    default_temperature = 1500,
    heat_capacity = "0kJ",
    base_color = { r = 130 / 255, g = 127 / 255, b = 127 / 255 },
    flow_color = { r = 130 / 255, g = 127 / 255, b = 127 / 255 },
    max_temperature = 1500,
    auto_barrel = false,
    draw_as_glow = true,
  },
  {
    type = "item",
    name = "angels-coil-glass-fiber",
    icon = "__angelssmeltinggraphics__/graphics/icons/wire-coil-glass.png",
    icon_size = 64,
    subgroup = "angels-glass-casting",
    order = "c",
    stack_size = 200,
    inventory_move_sound = item_sounds.wire_inventory_move,
    pick_sound = item_sounds.wire_inventory_pickup,
    drop_sound = item_sounds.wire_inventory_move,
  },
  -- CASTING RESULT
  {
    type = "item",
    name = "angels-plate-glass",
    icon = "__angelssmeltinggraphics__/graphics/icons/plate-glass.png",
    icon_size = 32,
    subgroup = "angels-glass-casting",
    order = "d",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  -- order e is reserved for glass fiber board
})
