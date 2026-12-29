bluez_monitor.rules = {
  {
    matches = { { { "device.name", "matches", "bluez_card.*" } } },
    apply_properties = {
      ["bluez5.a2dp.ldac.quality"] = "mq",
    },
  },
}
