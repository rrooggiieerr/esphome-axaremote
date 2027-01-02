# Taking control of the firmware

If you want to change the firmware yourself, the _ESPHome Device Builder_ will automatically
discover the PCB and suggest to take control over the device. You can then modify and run your own
ESPHome firmware on the PCB. After you install your own firmware, the PCB no longer gets automatic
firmware updates; you update it yourself from the _ESPHome Device Builder_.

_ESPHome example configuration after taking control of a PCB v0.5 or older_

```yaml
substitutions:
  name: axa-remote-pcb-4131b0
  friendly_name: AXA Remote 4131b0
packages:
  rrooggiieerr.axaremote: github://rrooggiieerr/esphome-axaremote/axa-remote-pcb.yaml@main
esphome:
  name: ${name}
  name_add_mac_suffix: false
  friendly_name: ${friendly_name}
api:
  encryption:
    key: ...

wifi:
  ssid: !secret wifi_ssid
  password: !secret wifi_password
```

For a PCB v0.6 the package is `axa-remote-pcb-v0.6.yaml` instead, which adds the
Bluetooth Proxy:

```yaml
packages:
  rrooggiieerr.axaremote: github://rrooggiieerr/esphome-axaremote/axa-remote-pcb-v0.6.yaml@main
```

## Installing your own firmware over Wi-Fi

So nobody else on your network can replace the firmware, the default firmware only accepts a
wireless install after you unlock it on the PCB:

1. Hold the __Boot__ button for 5 seconds until the Status LED blinks.
2. While the Status LED blinks, install your firmware wirelessly from the _ESPHome Device Builder_.
   It keeps blinking for 10 minutes, and stops when the install starts.

Without unlocking the PCB restarts as soon as the install starts, and the install fails.

Your own firmware doesn't have this lock. Protect it by requiring the encryption key of your
configuration for installs too, so only someone with that key can install firmware:

```yaml
ota:
  - id: !extend ota_esphome
    encryption:
```

The default firmware encrypts its connection to Home Assistant with a key that Home Assistant set
on the PCB. If you run the _ESPHome Device Builder_ as a Home Assistant add-on it gets this key
from Home Assistant. If you run it stand-alone, copy the key from Home Assistant into the
`encryption` `key` of your configuration before installing: on the device page in Home Assistant
choose _Show encryption key_. Otherwise Home Assistant asks for the new key after the install.

## Going back to the default firmware

To get automatic firmware updates again, you can add a button to your own firmware that installs
the default firmware over Wi-Fi. Add this to your configuration before you need it:

```yaml
http_request:

ota:
  - platform: http_request

button:
  - platform: template
    name: "Install default firmware"
    entity_category: config
    on_press:
      - ota.http_request.flash:
          url: https://rrooggiieerr.github.io/esphome-axaremote/firmware/axa-remote-pcb-v0.6-esp32.ota.bin
          md5_url: https://rrooggiieerr.github.io/esphome-axaremote/firmware/axa-remote-pcb-v0.6-esp32.ota.bin.md5
```

This is for PCB v0.6. For PCB v0.5 and older use `axa-remote-pcb-esp32.ota.bin` and
`axa-remote-pcb-esp32.ota.bin.md5` instead. Press the button in Home Assistant, and the PCB
downloads the default firmware and restarts with it.

Without such a button, install the default firmware with the install button for your PCB on the
[firmware page](https://rrooggiieerr.github.io/esphome-axaremote/). This needs a USB to serial
adapter connected to the serial pins of the PCB. If you let the installer erase the PCB, set up
Wi-Fi again afterwards.

## Setting the close duration

By default the firmware is configured to auto calibrate the unlock, open, close and lock durations
every time the window is closed from fully open to fully closed and locked. If you prefer to set a
fixed time for your window you can override this configuration. To do this open the window fully
and then close the window. The component will measure the time it takes until the lock is in one of
the locked states. By default the close duration is logged as info message to the ESPHome logging
console. You can then use this value to set the `close_duration` of your ESPHome configuration.

```yaml
cover:
  - id: !extend cover_axa1
    auto_calibrate: False
    close_duration: 35s
  - id: !extend cover_axa2
    auto_calibrate: False
    close_duration: 35s
```
