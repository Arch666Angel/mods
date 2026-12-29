-- This unit test validates that each technology uses something unlocked by each of its prerequisites.
-- A technology uses:
--   The ingredients of the recipes it unlocks, and the machines that craft those recipes or mine their ingredients
--   Its own science packs or trigger item, and labs that accept the science packs
--   Whatever the unlocked items need to work: rails for trains, guns for ammo, and an equipment grid and
--   power source for equipment
--
-- A prerequisite is used if it unlocks a recipe that makes one of the technology's ingredients, science packs or
-- trigger item, even if an earlier technology already makes the same thing.
-- For everything else, such as machines, something that is already available further down the tech tree doesn't
-- count as a use of the prerequisite.
--
-- A prerequisite is also used if it's the first to need something that the technology unlocks.
-- For example, a technology that makes liquid rubber can require the technology that turns it into solid rubber.
--
-- The following are not reported:
--   Prerequisites that another prerequisite already requires. The game hides these
--   Lower levels of the same technology
--   Military levels required by combat technologies
--   Technologies and prerequisites that don't unlock any recipes
local unit_test_functions = require("unit-test-functions")

-- Deliberate prerequisites
local prerequisites_to_ignore = {}

local function ignore_prerequisite(tech_name, prereq_name)
  prerequisites_to_ignore[tech_name] = prerequisites_to_ignore[tech_name] or {}
  prerequisites_to_ignore[tech_name][prereq_name] = true
end

-- Progression between base game technologies
ignore_prerequisite("automobilism", "logistics-2")
ignore_prerequisite("concrete", "advanced-material-processing")
ignore_prerequisite("electric-energy-accumulators", "electric-energy-distribution-1")
ignore_prerequisite("energy-shield-mk2-equipment", "power-armor")
ignore_prerequisite("fission-reactor-equipment", "power-armor")
ignore_prerequisite("flamethrower", "flammables")
ignore_prerequisite("fluid-handling", "automation-2")
ignore_prerequisite("gate", "military-2")
ignore_prerequisite("logistic-system", "logistic-robotics")
ignore_prerequisite("modular-armor", "heavy-armor")
ignore_prerequisite("personal-roboport-equipment", "construction-robotics")
ignore_prerequisite("railway", "logistics-2")
ignore_prerequisite("rocket-silo", "productivity-module-3")
ignore_prerequisite("rocket-silo", "speed-module-3")
ignore_prerequisite("rocketry", "flammables")
ignore_prerequisite("solar-panel-equipment", "solar-energy")
ignore_prerequisite("tank", "automobilism")

if script.active_mods["angelsaddons-storage"] then
  -- Progression, both store fluids
  ignore_prerequisite("angels-pressure-tanks", "fluid-handling")
  -- Silos and warehouses need steel, and warehouses follow silos
  ignore_prerequisite("angels-ore-silos", "steel-processing")
  ignore_prerequisite("angels-warehouses", "angels-ore-silos")
end

if script.active_mods["angelsrefining"] then
  -- Progression, washing follows the start of automation
  ignore_prerequisite("angels-water-washing-1", "automation")
  -- Ferrous and Cupric refining follow the refining tiers of the other ores
  ignore_prerequisite("angels-ore-advanced-floatation", "angels-ore-leaching")
end

if script.active_mods["angelspetrochem"] then
  -- Progression, the first fluid techs follow each other
  ignore_prerequisite("angels-basic-chemistry", "automation")
  ignore_prerequisite("angels-fluid-control", "angels-basic-chemistry")
  ignore_prerequisite("angels-water-treatment", "angels-fluid-control")
  ignore_prerequisite("fluid-handling", "angels-fluid-control")
  -- Electric boilers supply the steam for cracking
  ignore_prerequisite("angels-electric-boiler", "angels-steam-cracking-1")
  ignore_prerequisite("angels-electric-boiler-2", "angels-steam-cracking-2")
  ignore_prerequisite("angels-electric-boiler-3", "angels-advanced-chemistry-5")
  -- These unlock solid fuel recipes
  ignore_prerequisite("angels-gas-synthesis", "flammables")
  ignore_prerequisite("angels-nitrogen-processing-3", "flammables")
  -- Leads to deuterium fuel
  ignore_prerequisite("angels-water-chemistry-2", "nuclear-fuel-reprocessing")
end

if script.active_mods["angelssmelting"] then
  -- Most techs that need this machine also need the coolant recipes
  ignore_prerequisite("angels-strand-casting-2", "angels-coolant-1")
  -- Cooling steam gives purified water
  ignore_prerequisite("angels-cooling", "angels-water-treatment")
  -- The techs that follow need crushed ore
  ignore_prerequisite("angels-metallurgy-1", "angels-ore-crushing")
  -- Each tier of machine follows a tier of metallurgy
  ignore_prerequisite("angels-ore-processing-2", "angels-metallurgy-3")
  ignore_prerequisite("angels-ore-processing-3", "angels-metallurgy-4")
  ignore_prerequisite("angels-ore-processing-4", "angels-metallurgy-5")
  ignore_prerequisite("angels-powder-metallurgy-2", "angels-metallurgy-2")
  ignore_prerequisite("angels-powder-metallurgy-3", "angels-metallurgy-3")
  ignore_prerequisite("angels-powder-metallurgy-4", "angels-metallurgy-4")
  ignore_prerequisite("angels-powder-metallurgy-5", "angels-metallurgy-5")
  ignore_prerequisite("angels-strand-casting-2", "angels-metallurgy-3")
  ignore_prerequisite("angels-strand-casting-3", "angels-metallurgy-4")
  ignore_prerequisite("angels-strand-casting-4", "angels-metallurgy-5")
end

if script.active_mods["angelsbioprocessing"] then
  -- Progression, algae follow the start of automation
  ignore_prerequisite("angels-bio-processing-brown", "automation")
  -- Gardens give the first seeds
  ignore_prerequisite("angels-bio-farm-1", "angels-gardens")
  -- These process crops
  ignore_prerequisite("angels-bio-fermentation", "angels-bio-farm-1")
  ignore_prerequisite("angels-bio-nutrient-paste", "angels-bio-farm-1")
  -- Algae can be composted
  ignore_prerequisite("angels-composting", "angels-bio-processing-brown")
end

if script.active_mods["angelsrefining"] and script.active_mods["bobplates"] then
  -- Progression, both hold fluids
  ignore_prerequisite("bob-gas-canisters", "bob-fluid-canister-processing")
end

if script.active_mods["bobassembly"] then
  -- Electronics assembling machines follow the assembling machines
  ignore_prerequisite("bob-electronics-machine-1", "automation-2")
end

if script.active_mods["boblogistics"] then
  -- Inserters follow the belt tiers
  ignore_prerequisite("bob-bulk-inserter-2", "bob-express-inserter")
  ignore_prerequisite("bob-bulk-inserter-3", "bob-turbo-inserter")
  ignore_prerequisite("bob-bulk-inserter-4", "bob-ultimate-inserter")
  ignore_prerequisite("bob-express-inserter", "logistics-3")
  ignore_prerequisite("bob-turbo-inserter", "logistics-4")
  ignore_prerequisite("bob-ultimate-inserter", "logistics-5")
  ignore_prerequisite("fast-inserter", "logistics-2")
  -- Each tier of train follows the previous one, and wagons follow the trains
  ignore_prerequisite("bob-fluid-wagon-2", "bob-railway-2")
  ignore_prerequisite("bob-fluid-wagon-3", "bob-railway-3")
  ignore_prerequisite("bob-railway-2", "automated-rail-transportation")
  -- Logistic chests need robots
  ignore_prerequisite("logistic-system", "construction-robotics")
  -- Roboports follow robots
  ignore_prerequisite("bob-robo-modular-1", "robotics")
end

if script.active_mods["bobmodules"] and script.active_mods["angelsbioprocessing"] then
  -- The module techs that follow each tier need the crystals
  ignore_prerequisite("bob-modules-2", "angels-bio-processing-crystal-splinter-1")
  ignore_prerequisite("bob-modules-3", "angels-bio-processing-crystal-shard-1")
  ignore_prerequisite("bob-modules-4", "angels-bio-processing-crystal-full")
  -- Beacons follow the module tiers
  ignore_prerequisite("effect-transmission", "modules")
  ignore_prerequisite("effect-transmission-2", "bob-modules-2")
  ignore_prerequisite("effect-transmission-3", "bob-modules-3")
end

if script.active_mods["bobpower"] then
  -- Each tier of heat exchanger follows a tier of boiler
  ignore_prerequisite("bob-heat-exchanger-2", "bob-boiler-3")
end

if script.active_mods["bobvehicleequipment"] then
  -- Progression, the first vehicle equipment follows the equivalent base game technologies
  ignore_prerequisite("bob-vehicle-big-turret-equipment-1", "laser-turret")
  ignore_prerequisite("bob-vehicle-fission-cell-equipment-1", "bob-vehicle-solar-panel-equipment-1")
  ignore_prerequisite("bob-vehicle-fission-cell-equipment-1", "military-3")
  ignore_prerequisite("bob-vehicle-fission-reactor-equipment-1", "bob-vehicle-solar-panel-equipment-1")
  ignore_prerequisite("bob-vehicle-fission-reactor-equipment-1", "military-3")
  ignore_prerequisite("bob-vehicle-roboport-equipment-1", "construction-robotics")
  ignore_prerequisite("bob-vehicle-solar-panel-equipment-1", "solar-energy")
end

if script.active_mods["CircuitProcessing"] then
  -- The first tier of each module needs gems
  ignore_prerequisite("modules", "bob-gem-processing-3")
  -- The module techs that follow need insulated cable
  ignore_prerequisite("bob-modules-2", "angels-rubbers")
end

if script.active_mods["SeaBlock"] then
  -- Starting techs are locked behind the first military tech
  ignore_prerequisite("radar", "military")
  ignore_prerequisite("repair-pack", "military")
  ignore_prerequisite("stone-wall", "military")
  -- Progression, so that not too many techs depend directly on a science pack
  ignore_prerequisite("angels-logistic-silos", "logistic-system-3")
  ignore_prerequisite("angels-logistic-warehouses", "angels-logistic-silos")
  -- The crops that follow need fertilizer
  ignore_prerequisite("angels-bio-desert-farm", "angels-bio-farm-2")
  ignore_prerequisite("angels-bio-swamp-farm", "angels-bio-farm-2")
  ignore_prerequisite("angels-bio-temperate-farm", "angels-bio-farm-2")
  -- Farming is the first source of alien spores
  ignore_prerequisite("angels-bio-processing-alien-1", "angels-bio-farm-1")
  -- Advanced chemistry is one tier lower than in Angel's
  ignore_prerequisite("angels-electric-boiler-3", "angels-advanced-chemistry-4")
  -- Not strictly required, but kept for progression
  ignore_prerequisite("angels-advanced-chemistry-1", "fluid-handling")
  ignore_prerequisite("angels-bio-nutrient-paste", "fluid-handling")
  ignore_prerequisite("angels-oil-processing", "fluid-handling")
end

-- The military techs mark how far military research has progressed, so combat techs can require them
-- without using their weapons
local military_levels = {
  ["military"] = true,
  ["military-2"] = true,
  ["military-3"] = true,
  ["military-4"] = true,
}
local combat_techs = {
  ["artillery"] = true,
  ["atomic-bomb"] = true,
  ["bob-personal-laser-defense-equipment-2"] = true,
  ["bob-personal-laser-defense-equipment-5"] = true,
  ["bob-vehicle-big-turret-equipment-1"] = true,
  ["bob-vehicle-big-turret-equipment-3"] = true,
  ["bob-vehicle-laser-defense-equipment-2"] = true,
  ["bob-vehicle-laser-defense-equipment-5"] = true,
  ["bob-vehicle-shield-equipment-2"] = true,
  ["destroyer"] = true,
  ["discharge-defense-equipment"] = true,
  ["distractor"] = true,
  ["energy-shield-mk2-equipment"] = true,
  ["explosive-rocketry"] = true,
  ["gun-turret"] = true,
  ["heavy-armor"] = true,
  ["military-science-pack"] = true,
  ["personal-laser-defense-equipment"] = true,
  ["power-armor-mk2"] = true,
  ["spidertron"] = true,
  ["tank"] = true,
  ["uranium-ammo"] = true,
}

local barrel_subgroups = {
  ["empty-barrel"] = true,
  ["fill-barrel"] = true,
  ["bob-gas-bottle"] = true,
  ["bob-empty-gas-bottle"] = true,
  ["bob-canister"] = true,
  ["bob-empty-canister"] = true,
}

local rail_users = {
  ["artillery-wagon"] = true,
  ["cargo-wagon"] = true,
  ["fluid-wagon"] = true,
  ["locomotive"] = true,
  ["rail-chain-signal"] = true,
  ["rail-signal"] = true,
  ["train-stop"] = true,
}

local equipment_power_sources = {
  ["electric-energy-interface-equipment"] = true,
  ["generator-equipment"] = true,
  ["solar-panel-equipment"] = true,
}

-- Equipment that works without power
local unpowered_equipment = {
  ["inventory-bonus-equipment"] = true,
}

local starting_data = { unlocks = {}, uses = {}, ingredients = {}, products = {} }
local resource_products = {}
local lab_inputs = {}
local shared_equipment_categories = {}
local all_prerequisites = {}
local tech_data = {}

local function is_barrel_recipe(recipe)
  return barrel_subgroups[recipe.subgroup.name] or string.sub(recipe.name, -7, -1) == "-barrel"
end

local function is_recycling_recipe(recipe)
  for _, category_name in pairs(recipe.categories) do
    if category_name == "recycling" then
      return true
    end
  end
  return false
end

-- Items, fluids, crafting categories and so on are stored in the same table, so prefix the names with the type
local function get_key(type, name)
  return type .. " " .. name
end

local function get_keys(type, names)
  local result = {}
  for _, name in pairs(names) do
    table.insert(result, get_key(type, name))
  end
  return result
end

local function add_unlocks(unlocks, type, names)
  for _, key in pairs(get_keys(type, names)) do
    unlocks[key] = true
  end
end

-- Adds everything that can be mined by an entity with these resource categories
local function add_mined_products(unlocks, resource_categories)
  for category_name, _ in pairs(resource_categories or {}) do
    for key, _ in pairs(resource_products[category_name] or {}) do
      unlocks[key] = true
    end
  end
end

-- Each use is a list of alternatives, as a recipe can be crafted in any one of its categories
local function add_entity(data, entity)
  local unlocks = data.unlocks
  for category_name, _ in pairs(entity.crafting_categories or {}) do
    unlocks[get_key("category", category_name)] = true
  end
  if entity.type == "lab" then
    add_unlocks(unlocks, "lab", entity.lab_inputs)
  elseif entity.type == "mining-drill" then
    add_mined_products(unlocks, entity.resource_categories)
  elseif entity.type == "boiler" or entity.type == "offshore-pump" then
    for _, fluidbox in pairs(entity.fluidbox_prototypes) do
      if fluidbox.filter and fluidbox.production_type == "output" then
        unlocks[get_key("fluid", fluidbox.filter.name)] = true
      end
    end
  elseif rail_users[entity.type] then
    table.insert(data.uses, { "rail" })
  end

  if entity.grid_prototype then
    add_unlocks(unlocks, "grid", entity.grid_prototype.equipment_categories)
  end
  if entity.attack_parameters then
    add_unlocks(unlocks, "gun", entity.attack_parameters.ammo_categories or {})
  end
  for _, gun in pairs(entity.guns or {}) do
    add_unlocks(unlocks, "gun", gun.attack_parameters.ammo_categories or {})
  end
end

local function add_equipment(data, equipment)
  table.insert(data.uses, get_keys("grid", equipment.equipment_categories))
  if equipment_power_sources[equipment.type] then
    -- Power is shared by everything in the same grid, even equipment in other categories
    for _, category_name in pairs(equipment.equipment_categories) do
      data.unlocks[get_key("power", category_name)] = true
      for shared_name, _ in pairs(shared_equipment_categories[category_name] or {}) do
        data.unlocks[get_key("power", shared_name)] = true
      end
    end
  elseif not unpowered_equipment[equipment.type] then
    table.insert(data.uses, get_keys("power", equipment.equipment_categories))
  end
end

local function add_product(data, product)
  local unlocks = data.unlocks
  unlocks[get_key(product.type, product.name)] = true
  if product.type ~= "item" then
    return
  end

  local item = prototypes.item[product.name]
  if item.burnt_result then
    unlocks[get_key("item", item.burnt_result.name)] = true
  end
  for _, launch_product in pairs(item.rocket_launch_products) do
    unlocks[get_key(launch_product.type, launch_product.name)] = true
  end

  if lab_inputs[item.name] then
    table.insert(data.uses, { get_key("lab", item.name) })
  end
  if item.type == "ammo" then
    table.insert(data.uses, { get_key("gun", item.ammo_category.name) })
  elseif item.type == "gun" then
    add_unlocks(unlocks, "gun", item.attack_parameters.ammo_categories or {})
  elseif item.type == "rail-planner" then
    unlocks["rail"] = true
  end
  if item.equipment_grid then
    add_unlocks(unlocks, "grid", item.equipment_grid.equipment_categories)
  end
  if item.place_as_equipment_result then
    add_equipment(data, item.place_as_equipment_result)
  end
  if item.place_result then
    add_entity(data, item.place_result)
  end
end

local function add_recipe(data, recipe)
  if is_recycling_recipe(recipe) then
    return
  end

  table.insert(data.uses, get_keys("category", recipe.categories))

  -- Barrelling recipes touch most fluids, so would hide unused prerequisites
  if is_barrel_recipe(recipe) then
    return
  end

  data.has_recipes = true
  for _, product in pairs(recipe.products) do
    data.products[get_key(product.type, product.name)] = true
    add_product(data, product)
  end
  for _, ingredient in pairs(recipe.ingredients) do
    local key = get_key(ingredient.type, ingredient.name)
    table.insert(data.ingredients, key)
    table.insert(data.uses, { key })
  end
end

-- Returns every direct and indirect prerequisite of a tech
local function get_all_prerequisites(tech)
  local result = all_prerequisites[tech.name]
  if not result then
    result = {}
    for prereq_name, prereq in pairs(tech.prerequisites) do
      result[prereq_name] = prereq
      for name, indirect_prereq in pairs(get_all_prerequisites(prereq)) do
        result[name] = indirect_prereq
      end
    end
    all_prerequisites[tech.name] = result
  end

  return result
end

-- Returns what a tech unlocks, what the unlocks use, and what is used to research it
-- Products are what the unlocked recipes make. Ingredients are what those recipes and the research need
local function get_tech_data(tech)
  local result = tech_data[tech.name]
  if result then
    return result
  end

  result = {
    unlocks = {},
    uses = {},
    research_uses = {},
    products = {},
    ingredients = {},
    has_recipes = false,
  }
  for _, effect in pairs(tech.effects) do
    if effect.type == "unlock-recipe" then
      add_recipe(result, prototypes.recipe[effect.recipe])
    end
  end

  for _, ingredient in pairs(tech.research_unit_ingredients) do
    local key = get_key("item", ingredient.name)
    table.insert(result.ingredients, key)
    table.insert(result.research_uses, { key })
    table.insert(result.research_uses, { get_key("lab", ingredient.name) })
  end
  local trigger = tech.research_trigger
  if trigger then
    if trigger.item then
      local item_name = type(trigger.item) == "table" and trigger.item.name or trigger.item
      local key = get_key("item", item_name)
      table.insert(result.ingredients, key)
      table.insert(result.research_uses, { key })
    elseif trigger.fluid then
      local key = get_key("fluid", trigger.fluid)
      table.insert(result.ingredients, key)
      table.insert(result.research_uses, { key })
    end
  end

  tech_data[tech.name] = result
  return result
end

local function is_any_unlocked(use, unlocks)
  for _, key in pairs(use) do
    if unlocks[key] then
      return true
    end
  end
  return false
end

local function is_unlocked_by_techs(use, techs)
  for _, tech in pairs(techs) do
    if is_any_unlocked(use, get_tech_data(tech).unlocks) then
      return true
    end
  end
  return false
end

local function make_lookups()
  for _, lab in pairs(prototypes.get_entity_filtered({ { filter = "type", type = "lab" } })) do
    for _, item_name in pairs(lab.lab_inputs) do
      lab_inputs[item_name] = true
    end
  end

  -- Find the equipment categories that can be used in the same grid as each equipment category
  for _, grid in pairs(prototypes.equipment_grid) do
    for _, category_name in pairs(grid.equipment_categories) do
      local shared_categories = shared_equipment_categories[category_name] or {}
      shared_equipment_categories[category_name] = shared_categories
      for _, shared_name in pairs(grid.equipment_categories) do
        shared_categories[shared_name] = true
      end
    end
  end
end

local function make_starting_data()
  local starting_unlocks = starting_data.unlocks
  for _, entity in pairs(prototypes.get_entity_filtered({ { filter = "hidden", invert = true, mode = "and" } })) do
    for _, loot_item in pairs(entity.loot or {}) do
      starting_unlocks[get_key("item", loot_item.name)] = true
    end
  end

  local mining_filters = {
    { filter = "hidden", invert = true, mode = "and" },
    { filter = "minable", mode = "and" },
    { filter = "autoplace", mode = "and" },
  }
  for _, entity in pairs(prototypes.get_entity_filtered(mining_filters)) do
    -- Resources need a character or mining drill that can mine them. Anything else can be mined by hand
    local unlocks = starting_unlocks
    if entity.type == "resource" then
      unlocks = resource_products[entity.resource_category] or {}
      resource_products[entity.resource_category] = unlocks
    end
    for _, product in pairs(entity.mineable_properties.products or {}) do
      unlocks[get_key(product.type, product.name)] = true
    end
  end

  for _, tile in pairs(prototypes.tile) do
    if tile.fluid then
      starting_unlocks[get_key("fluid", tile.fluid.name)] = true
    end
  end

  local recipe_filters = {
    { filter = "hidden", invert = true, mode = "and" },
    { filter = "enabled", mode = "and" },
  }
  for _, recipe in pairs(prototypes.get_recipe_filtered(recipe_filters)) do
    add_recipe(starting_data, recipe)
  end

  local character = prototypes.entity["character"]
  for category_name, _ in pairs(character.crafting_categories) do
    starting_unlocks[get_key("category", category_name)] = true
  end
  add_mined_products(starting_unlocks, character.resource_categories)
end

-- Removes the level and the "bob-" prefix, as Bob's adds higher levels of base game techs
local function get_series_name(tech_name)
  local name = string.gsub(tech_name, "^bob%-", "")
  name = string.gsub(name, "%-m?k?t?%d+", "")
  return name
end

-- Returns true if both techs are levels of the same technology, such as "battery" and "bob-battery-2"
local function is_same_series(tech_name, prereq_name)
  return get_series_name(tech_name) == get_series_name(prereq_name)
end

-- Returns the direct prerequisites, without any that another prerequisite already requires
local function get_visible_prerequisites(tech)
  local result = {}
  for prereq_name, prereq in pairs(tech.prerequisites) do
    result[prereq_name] = prereq
  end
  for _, prereq in pairs(tech.prerequisites) do
    for name, _ in pairs(get_all_prerequisites(prereq)) do
      result[name] = nil
    end
  end
  return result
end

-- Returns the names of the techs that the tech needs to have as prerequisites once the unused one is removed
local function get_replacements(tech, uses, unused_prereq, kept_techs)
  local data = get_tech_data(tech)
  local indirect_prereqs = get_all_prerequisites(unused_prereq)
  local replacements = {}

  for _, use in pairs(uses) do
    if
      not is_any_unlocked(use, data.unlocks)
      and not is_unlocked_by_techs(use, kept_techs)
    then
      -- Use the earliest tech that unlocks this
      local earliest, earliest_count
      for _, prereq in pairs(indirect_prereqs) do
        if is_any_unlocked(use, get_tech_data(prereq).unlocks) then
          local count = table_size(get_all_prerequisites(prereq))
          if not earliest or count < earliest_count then
            earliest = prereq
            earliest_count = count
          end
        end
      end
      if earliest then
        replacements[earliest.name] = earliest
      end
    end
  end

  local names = {}
  for name, _ in pairs(get_visible_prerequisites({ prerequisites = replacements })) do
    table.insert(names, string.format("%q", name))
  end
  return names
end

-- Returns true if the prerequisite is the first to use something that the tech unlocks
local function is_first_user(prereq, tech, earlier_uses)
  local unlocks = get_tech_data(tech).unlocks
  for _, use in pairs(get_tech_data(prereq).uses) do
    for _, key in pairs(use) do
      if unlocks[key] and not earlier_uses[key] then
        return true
      end
    end
  end
  return false
end

local function add_used_keys(result, uses)
  for _, use in pairs(uses) do
    for _, key in pairs(use) do
      result[key] = true
    end
  end
end

local function is_prerequisite_ignored(tech_name, prereq_name)
  local ignored_prereqs = prerequisites_to_ignore[tech_name]
  return (ignored_prereqs and ignored_prereqs[prereq_name])
    or (combat_techs[tech_name] and military_levels[prereq_name])
    or is_same_series(tech_name, prereq_name)
end

local function check_tech(tech)
  local data = get_tech_data(tech)
  if not data.has_recipes then
    return unit_test_functions.test_successful
  end

  local visible_prereqs = get_visible_prerequisites(tech)
  local earlier_techs = {}
  local earlier_uses = {}
  add_used_keys(earlier_uses, starting_data.uses)
  for name, prereq in pairs(get_all_prerequisites(tech)) do
    if not visible_prereqs[name] then
      earlier_techs[name] = prereq
      add_used_keys(earlier_uses, get_tech_data(prereq).uses)
    end
  end

  -- Find what the tech uses that isn't available before its direct prerequisites
  local uses = {}
  local new_uses = {}
  for _, use_list in pairs({ data.uses, data.research_uses }) do
    for _, use in pairs(use_list) do
      if not is_any_unlocked(use, starting_data.unlocks) then
        table.insert(uses, use)
        if not is_unlocked_by_techs(use, earlier_techs) then
          table.insert(new_uses, use)
        end
      end
    end
  end

  local kept_techs = {}
  local unused_prereqs = {}
  for prereq_name, prereq in pairs(visible_prereqs) do
    local prereq_data = get_tech_data(prereq)
    local used = is_prerequisite_ignored(tech.name, prereq_name)
      or not prereq_data.has_recipes
      or is_any_unlocked(data.ingredients, prereq_data.products)
    for _, use in pairs(new_uses) do
      used = used or is_any_unlocked(use, prereq_data.unlocks)
    end
    used = used or is_first_user(prereq, tech, earlier_uses)

    if used then
      kept_techs[prereq_name] = prereq
      for name, indirect_prereq in pairs(get_all_prerequisites(prereq)) do
        kept_techs[name] = indirect_prereq
      end
    else
      unused_prereqs[prereq_name] = prereq
    end
  end

  local result = unit_test_functions.test_successful
  for prereq_name, prereq in pairs(unused_prereqs) do
    local msg = string.format("Tech %q doesn't use anything unlocked by prerequisite %q.", tech.name, prereq_name)
    local replacements = get_replacements(tech, uses, prereq, kept_techs)
    if #replacements > 0 then
      msg = msg .. " It could be replaced by " .. table.concat(replacements, ", ") .. "."
    end
    unit_test_functions.print_msg(msg)
    result = unit_test_functions.test_failed
  end
  return result
end

local unit_test_015 = function()
  local unit_test_result = unit_test_functions.test_successful
  make_lookups()
  make_starting_data()

  local tech_filters = {
    { filter = "hidden", invert = true, mode = "and" },
    { filter = "enabled", mode = "and" },
  }
  for _, tech in pairs(prototypes.get_technology_filtered(tech_filters)) do
    if check_tech(tech) ~= unit_test_functions.test_successful then
      unit_test_result = unit_test_functions.test_failed
    end
  end

  return unit_test_result
end

return unit_test_015
