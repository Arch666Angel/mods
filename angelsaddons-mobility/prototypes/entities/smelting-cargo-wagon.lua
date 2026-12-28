local cargo_minimap_representation = data.raw["cargo-wagon"]["cargo-wagon"].minimap_representation
local cargo_selected_minimap_representation = data.raw["cargo-wagon"]["cargo-wagon"].selected_minimap_representation

local funcs = require("prototypes.train-functions")
local simulations = require("prototypes.factoriopedia-simulations")
local item_sounds = require("__base__.prototypes.item_sounds")

data:extend({
  {
    type = "equipment-grid",
    name = "angels-smelting-cargo-wagon",
    width = 12,
    height = 12,
    equipment_categories = { "angels-void" }, --"angels-energy", "angels-repair", "angels-heavy-defense", "angels-construction", "angels-movement"
  },
})

funcs.generate_train_items({
  type = "item-with-entity-data",
  name = "angels-smelting-cargo-wagon",
  icon = "__angelsaddons-mobility-graphics-smelting__/graphics/icons/smelting-cargo-wagon.png",
  icon_size = 64,
  subgroup = "angels-smeltingtrain",
  order = "z[angel-train]-b[smelting]-c[cargo-wagon]",
  place_result = "angels-smelting-cargo-wagon",
  stack_size = 5,
  inventory_move_sound = item_sounds.metal_large_inventory_move,
  pick_sound = item_sounds.locomotive_inventory_pickup,
  drop_sound = item_sounds.metal_large_inventory_move,
})

funcs.generate_train_entities({
  type = "cargo-wagon",
  name = "angels-smelting-cargo-wagon",
  icon = "__angelsaddons-mobility-graphics-smelting__/graphics/icons/smelting-cargo-wagon.png",
  icon_size = 64,
  flags = { "placeable-neutral", "player-creation", "placeable-off-grid" },
  inventory_size = 64,
  minable = { mining_time = 0.5, result = "angels-smelting-cargo-wagon" },
  mined_sound = { filename = "__core__/sound/deconstruct-medium.ogg" },
  max_health = 1000,
  corpse = "medium-remnants",
  dying_explosion = "medium-explosion",
  factoriopedia_simulation = simulations.factoriopedia_smelting_wagon,
  collision_box = { { -0.6, -2.4 }, { 0.6, 2.4 } },
  selection_box = { { -1, -2.703125 }, { 1, 3.296875 } },
  weight = 2000,
  max_speed = 1.5,
  braking_force = 0.1,
  friction_force = 0.50,
  vertical_selection_shift = -0.796875,
  air_resistance = 0.01,
  connection_distance = 3,
  joint_distance = 4,
  energy_per_hit_point = 5,
  equipment_grid = "angels-smelting-cargo-wagon",
  fast_replaceable_group = "cargo-wagon",
  allow_robot_dispatch_in_automatic_mode = true,
  minimap_representation = cargo_minimap_representation,
  selected_minimap_representation = cargo_selected_minimap_representation,
  allow_manual_color = true,
  color = funcs.default_train_colors.smelting,
  resistances = {
    {
      type = "fire",
      decrease = 15,
      percent = 50,
    },
    {
      type = "physical",
      decrease = 15,
      percent = 30,
    },
    {
      type = "impact",
      decrease = 50,
      percent = 60,
    },
    {
      type = "explosion",
      decrease = 15,
      percent = 30,
    },
    {
      type = "acid",
      decrease = 10,
      percent = 20,
    },
  },
  back_light = {
    {
      minimum_darkness = 0.3,
      color = { 1, 0.1, 0.05, 0 },
      shift = { -0.6, 3.5 },
      size = 2,
      intensity = 0.6,
      add_perspective = true,
    },
    {
      minimum_darkness = 0.3,
      color = { 1, 0.1, 0.05, 0 },
      shift = { 0.6, 3.5 },
      size = 2,
      intensity = 0.6,
      add_perspective = true,
    },
  },
  stand_by_light = {
    {
      minimum_darkness = 0.3,
      color = { 0.05, 0.2, 1, 0 },
      shift = { -0.6, -3.5 },
      size = 2,
      intensity = 0.5,
      add_perspective = true,
    },
    {
      minimum_darkness = 0.3,
      color = { 0.05, 0.2, 1, 0 },
      shift = { 0.6, -3.5 },
      size = 2,
      intensity = 0.5,
      add_perspective = true,
    },
  },
  pictures = {
    rotated = {
      layers = {
        util.sprite_load(
          "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon",
          {
            dice = 4,
            priority = "very-low",
            allow_low_quality_rotation = true,
            back_equals_front = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train",
          }
        ),
        util.sprite_load(
          "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-mask",
          {
            dice = 4,
            priority = "very-low",
            apply_runtime_tint = true,
            tint_as_overlay = true,
            flags = { "mask" },
            allow_low_quality_rotation = true,
            back_equals_front = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train",
          }
        ),
        util.sprite_load(
          "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-shadow",
          {
            dice = 4,
            priority = "very-low",
            flags = { "shadow" },
            draw_as_shadow = true,
            allow_low_quality_rotation = true,
            back_equals_front = true,
            direction_count = 128,
            scale = 0.5,
            usage = "train",
          }
        ),
      },
    },
    slope_angle_between_frames = 1.25,
    slope_back_equals_front = true,
    sloped = funcs.use_sloped_train_features
        and {
          layers = {
            util.sprite_load(
              "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-sloped",
              {
                dice = 4,
                priority = "very-low",
                direction_count = 80,
                scale = 0.5,
                usage = "train",
              }
            ),
            util.sprite_load(
              "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-sloped-mask",
              {
                dice = 4,
                priority = "very-low",
                apply_runtime_tint = true,
                tint_as_overlay = true,
                flags = { "mask" },
                direction_count = 80,
                scale = 0.5,
                usage = "train",
              }
            ),
            util.sprite_load(
              "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-sloped-shadow",
              {
                dice = 4,
                priority = "very-low",
                flags = { "shadow" },
                draw_as_shadow = true,
                direction_count = 80,
                scale = 0.5,
                usage = "train",
              }
            ),
          },
        }
      or nil,
  },
  horizontal_doors = {
    layers = {
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-horizontal",
        {
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-horizontal-mask",
        {
          apply_runtime_tint = true,
          tint_as_overlay = true,
          flags = { "mask" },
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-horizontal-shadow",
        {
          flags = { "shadow" },
          draw_as_shadow = true,
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
    },
  },
  vertical_doors = {
    layers = {
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-vertical",
        {
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-vertical-mask",
        {
          apply_runtime_tint = true,
          tint_as_overlay = true,
          flags = { "mask" },
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
      util.sprite_load(
        "__angelsaddons-mobility-graphics-smelting__/graphics/entity/smelting-cargo-wagon/smelting-cargo-wagon-door-vertical-shadow",
        {
          flags = { "shadow" },
          draw_as_shadow = true,
          frame_count = 8,
          scale = 0.5,
          usage = "train",
        }
      ),
    },
  },
  wheels = funcs.standard_train_wheels,
  drive_over_tie_trigger = {
    type = "play-sound",
    sound = sound_variations(
      "__base__/sound/train-tie",
      6,
      0.4,
      { volume_multiplier("main-menu", 2.4), volume_multiplier("driving", 1.3) }
    ),
  },
  tie_distance = 50,
  working_sound = {
    sound = {
      filename = "__base__/sound/train-wheels.ogg",
      volume = 0.6,
    },
    match_volume_to_activity = true,
  },
  open_sound = { filename = "__base__/sound/machine-open.ogg", volume = 0.85 },
  close_sound = { filename = "__base__/sound/machine-close.ogg", volume = 0.75 },
  impact_category = "metal",
})
