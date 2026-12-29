local OV = angelsmods.functions.OV

-- Clay brick
OV.add_prereq({
  "angels-thermal-water-extraction",
  "angels-water-treatment-2",
  "angels-water-washing-2",
  "oil-gathering",
}, "angels-stone-smelting-1")

-- Concrete brick
OV.add_prereq({
  "angels-advanced-chemistry-2",
  "angels-slag-processing-2",
  "angels-thermal-water-extraction-2",
  "angels-water-treatment-3",
}, "angels-stone-smelting-2")

-- Reinforced concrete brick
OV.add_prereq({
  "angels-advanced-chemistry-4",
  "angels-slag-processing-3",
  "angels-water-treatment-4",
}, "angels-stone-smelting-3")

-- Steel plate
OV.add_prereq({
  "angels-water-washing-2",
}, "steel-processing")

-- Aluminium plate
OV.add_prereq({
  "angels-thermal-water-extraction-2",
  "angels-water-treatment-3",
  "automation-3",
}, "angels-aluminium-smelting-1")

-- Titanium plate
OV.add_prereq({
  "angels-slag-processing-3",
  "angels-water-treatment-4",
}, "angels-titanium-smelting-1")

-- Tungsten plate
OV.add_prereq({
  "angels-advanced-ore-refining-4",
  "angels-thorium-power",
}, "angels-tungsten-smelting-1")

if mods["bobplates"] then
  -- Bronze
  OV.add_prereq({
    "angels-advanced-chemistry-1",
    "angels-cooling",
    "angels-ore-floatation",
    "angels-powder-metallurgy-2",
    "angels-strand-casting-1",
    "angels-thermal-water-extraction",
    "angels-water-washing-2",
    "bob-electronics-machine-test",
  }, "bob-alloy-processing")

  -- Bronze plate only
  OV.add_prereq({
    "angels-ore-processing-1",
    "bob-electronics-machine-1",
  }, "angels-bronze-smelting-1")

  -- Brass
  OV.add_prereq({
    "angels-metallurgy-3",
  }, "bob-brass-processing")
  if mods["bobassembly"] then
    OV.add_prereq({
      "automation-3",
    }, "bob-brass-processing")
  end

  -- Titanium
  OV.add_prereq({
    "angels-advanced-chemistry-4",
    "angels-metallurgy-4",
    "automation-4",
    "bob-electronics-machine-2",
  }, "bob-titanium-processing")

  -- Tungsten
  OV.add_prereq({
    "angels-advanced-chemistry-5",
    "angels-metallurgy-5",
    "angels-ore-processing-4",
    "automation-5",
  }, "bob-tungsten-processing")

  -- Bob's processing techs unlock pipes, gears, and bearings
  -- Techs that only use the metal itself just need the smelting tech
  local function replace_prereq(tech_names, old_prereq, new_prereq)
    for _, tech_name in pairs(tech_names) do
      local tech = data.raw.technology[tech_name]
      for _, prereq in pairs(tech and tech.prerequisites or {}) do
        if prereq == old_prereq then
          OV.remove_prereq(tech_name, old_prereq)
          OV.add_prereq(tech_name, new_prereq)
        end
      end
    end
  end
  replace_prereq({ "bob-electronics-machine-1" }, "bob-alloy-processing", "angels-bronze-smelting-1")
  replace_prereq({ "bob-grinding" }, "bob-silicon-processing", "angels-silicon-smelting-1")
  replace_prereq({ "effect-transmission" }, "bob-cobalt-processing", "angels-brass-smelting-1")
  replace_prereq({
    "advanced-material-processing-3",
    "bob-personal-laser-defense-equipment-4",
    "bob-solar-energy-3",
    "bob-solar-panel-equipment-3",
    "bob-vehicle-big-turret-equipment-2",
    "bob-vehicle-laser-defense-equipment-4",
    "bob-vehicle-solar-panel-equipment-3",
    "effect-transmission-2",
    "low-density-structure",
  }, "bob-titanium-processing", "angels-titanium-smelting-1")
  replace_prereq({ "bob-heat-shield", "bob-robots-3" }, "bob-tungsten-processing", "angels-tungsten-smelting-1")
  replace_prereq({
    "bob-electric-pole-4",
    "bob-electric-substation-4",
    "bob-robotics-4",
  }, "bob-nitinol-processing", "angels-nitinol-smelting-1")

  -- These use Invar instead of Cobalt Steel
  OV.remove_prereq({
    "bob-vehicle-big-turret-equipment-1",
    "power-armor-mk2",
  }, "bob-cobalt-processing")

  -- Circuits
  OV.add_prereq({
    "angels-metallurgy-5",
  }, "bob-advanced-processing-unit")
elseif mods["bobelectronics"] then
  OV.add_prereq({
    "angels-metallurgy-5",
  }, "bob-advanced-processing-unit")

  if mods["bobassembly"] then
    OV.add_prereq({
      "automation-4",
      "bob-electronics-machine-2",
    }, "angels-titanium-smelting-1")
    OV.add_prereq({
      "automation-5",
    }, "angels-tungsten-smelting-1")
  end
end
