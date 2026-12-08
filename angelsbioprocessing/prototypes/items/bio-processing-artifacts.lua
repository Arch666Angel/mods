-------------------------------------------------------------------------------
-- RED ARTIFACTS --------------------------------------------------------------
-------------------------------------------------------------------------------
local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-red",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-red.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "a[red]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- YELLOW ARTIFACTS -----------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-yellow",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-yellow.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "b[yellow]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- ORANGE ARTIFACTS -----------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-orange",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-orange.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "c[orange]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- BLUE ARTIFACTS -------------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-blue",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-blue.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "d[blue]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- PURPLE ARTIFACTS -----------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-purple",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-purple.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "e[purple]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- GREEN ARTIFACTS ------------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-green",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-green.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "f[green]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})

-------------------------------------------------------------------------------
-- BASE ARTIFACTS (pink) ------------------------------------------------------
-------------------------------------------------------------------------------
data:extend({
  --PRE ARTIFACT
  {
    type = "item",
    name = "angels-alien-pre-artifact-base",
    icon = "__angelsbioprocessinggraphics__/graphics/icons/alien-pre-artifact-base.png",
    icon_size = 32,
    subgroup = "angels-bio-processing-alien-pre",
    order = "g[base]",
    stack_size = 200,
    inventory_move_sound = item_sounds.resource_inventory_move,
    pick_sound = item_sounds.resource_inventory_pickup,
    drop_sound = item_sounds.resource_inventory_move,
  },
})
