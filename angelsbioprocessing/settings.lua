data:extend({
  {
    type = "double-setting",
    name = "angels-bio-tile-pollution-absorbtion-multiplier",
    setting_type = "startup",
    default_value = 2,
    minimum_value = 0,
    maximum_value = 10,
    order = "a",
  },
  {
    type = "string-setting",
    name = "angels-bio-refugium-puffer-sounds",
    setting_type = "startup",
    default_value = "normal",
    allowed_values = { "normal", "occasional", "off" },
    order = "b",
  },
})
