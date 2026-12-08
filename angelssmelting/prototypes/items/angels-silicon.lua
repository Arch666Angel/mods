local show_formula = settings.startup["angels-show-chemical-formula"].value
local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  -- ORE
  {
    type = "item",
    name = "angels-quartz",
    icon = "__angelssmeltinggraphics__/graphics/icons/ore-silica.png",
    icon_size = 32,
    subgroup = "angels-silicon",
    order = "a",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  -- SMELTING INTERMEDIATE
  {
    type = "item",
    name = "angels-processed-silica",
    icon = "__angelssmeltinggraphics__/graphics/icons/processed-silica.png",
    icon_size = 64,
    subgroup = "angels-silicon",
    order = "b",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  {
    type = "item",
    name = "angels-pellet-silica",
    icon = "__angelssmeltinggraphics__/graphics/icons/pellet-silica.png",
    icon_size = 64,
    subgroup = "angels-silicon",
    order = "c",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  {
    type = "fluid",
    name = "angels-liquid-trichlorosilane",
    localised_description = show_formula
        and { "tooltip-description.chemical-formula", "HCl[font=default-tiny-bold]3[/font]Si" }
      or nil,
    icons = angelsmods.functions.create_liquid_fluid_icon(
      { "__angelssmeltinggraphics__/graphics/icons/molecule-trichlorosilane.png", 72 },
      "SiHCl"
    ),
    subgroup = "angels-silicon",
    order = "d",
    default_temperature = 0,
    heat_capacity = "0kJ",
    base_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    flow_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    max_temperature = 0,
  },
  {
    type = "fluid",
    name = "angels-gas-silane",
    localised_description = show_formula
        and { "tooltip-description.chemical-formula", "H[font=default-tiny-bold]4[/font]Si" }
      or nil,
    icons = angelsmods.functions.create_gas_fluid_icon(
      { "__angelssmeltinggraphics__/graphics/icons/molecule-silane.png", 72 },
      "SiHH"
    ),
    subgroup = "angels-silicon",
    order = "e",
    default_temperature = 0,
    heat_capacity = "0kJ",
    base_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    flow_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    max_temperature = 0,
  },
  -- SMELTING RESULTS
  {
    type = "item",
    name = "angels-ingot-silicon",
    icon = "__angelssmeltinggraphics__/graphics/icons/ingot-silicon.png",
    icon_size = 64,
    subgroup = "angels-silicon",
    order = "f",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
  {
    type = "item",
    name = "angels-powder-silicon",
    icon = "__angelssmeltinggraphics__/graphics/icons/powder-silica.png",
    icon_size = 64,
    subgroup = "angels-silicon",
    order = "g",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
  -- CASTING INTERMEDIATE
  {
    type = "fluid",
    name = "angels-liquid-molten-silicon",
    icon = "__angelssmeltinggraphics__/graphics/icons/molten-silicon.png",
    icon_size = 64,
    subgroup = "angels-silicon-casting",
    order = "h",
    default_temperature = 1414,
    heat_capacity = "0kJ",
    base_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    flow_color = { r = 209 / 255, g = 209 / 255, b = 209 / 255 },
    max_temperature = 1414,
    auto_barrel = false,
    draw_as_glow = true,
  },
  {
    type = "item",
    name = "angels-mono-silicon-seed",
    icon = "__angelssmeltinggraphics__/graphics/icons/silicon-seed.png",
    icon_size = 32,
    subgroup = "angels-silicon-casting",
    order = "i",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  {
    type = "item",
    name = "angels-quartz-crucible",
    icon = "__angelssmeltinggraphics__/graphics/icons/silicon-crucible.png",
    icon_size = 32,
    subgroup = "angels-silicon-casting",
    order = "j",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
  -- CASTING RESULT
  {
    type = "item",
    name = "angels-mono-silicon",
    icon = "__angelssmeltinggraphics__/graphics/icons/silicon-mono.png",
    icon_size = 32,
    subgroup = "angels-silicon-casting",
    order = "k",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
  {
    type = "item",
    name = "angels-silicon-wafer",
    icon = "__angelssmeltinggraphics__/graphics/icons/silicon-wafer.png",
    icon_size = 32,
    subgroup = "angels-silicon-casting",
    order = "l",
    stack_size = 200,
    inventory_move_sound = item_sounds.metal_small_inventory_move,
    pick_sound = item_sounds.metal_small_inventory_pickup,
    drop_sound = item_sounds.metal_small_inventory_move,
  },
})

if mods["bobplates"] and mods["boblogistics"] then
  data:extend({
    {
      type = "item",
      name = "bob-ceramic-pipe",
      icon = "__boblogistics__/graphics/icons/pipe/ceramic-pipe.png",
      icon_size = 64,
      subgroup = "bob-pipe",
      order = "a[pipe]-a[pipe]-3-3",
      place_result = "bob-ceramic-pipe",
      stack_size = 100,
      drop_sound = {
        filename = "__base__/sound/item/brick-inventory-move.ogg",
        volume = 0.5,
      },
      inventory_move_sound = {
        filename = "__base__/sound/item/brick-inventory-move.ogg",
        volume = 0.5,
      },
      pick_sound = {
        filename = "__base__/sound/item/brick-inventory-pickup.ogg",
        volume = 0.6,
      },
      weight = 5000,
    },

    {
      type = "item",
      name = "bob-ceramic-pipe-to-ground",
      icon = "__boblogistics__/graphics/icons/pipe/ceramic-pipe-to-ground.png",
      icon_size = 64,
      subgroup = "bob-pipe-to-ground",
      order = "a[pipe]-b[pipe-to-ground]-3-3",
      place_result = "bob-ceramic-pipe-to-ground",
      stack_size = 50,
      drop_sound = {
        filename = "__base__/sound/item/brick-inventory-move.ogg",
        volume = 0.5,
      },
      inventory_move_sound = {
        filename = "__base__/sound/item/brick-inventory-move.ogg",
        volume = 0.5,
      },
      pick_sound = {
        filename = "__base__/sound/item/brick-inventory-pickup.ogg",
        volume = 0.6,
      },
      weight = 20000,
    },
  })
end
