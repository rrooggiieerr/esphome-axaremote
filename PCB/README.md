# PCB for AXA Remote

[![GitHub Release][releases-shield]][releases]
[![Licence][license-shield]][license]
[![Maintainer][maintainer-shield]][maintainer]  
[![GitHub Sponsors][github-shield]][github]
[![PayPal][paypal-shield]][paypal]
[![BuyMeCoffee][buymecoffee-shield]][buymecoffee]
[![Patreon][patreon-shield]][patreon]

## Introduction

I designed a PCB that fits in the battery compartment of the AXA Remote and can control up to two
window openers. Only minor modifications to the battery compartment are needed. Contact me if you
would like to buy one! You can find my email address on [my GitHub profile](https://github.com/rrooggiieerr).

![PCB](PCB.png)

This PCB or the ESPHome External Component is in no way affiliated with the AXA Home Security brand.

### Features

- Fits in the AXA Remote battery compartment  
  Two slits in the PCB allow you to slide the PCB over the battery dividers in the battery
  compartment.
- Control up to two AXA Remote window openers  
  Two LIN converters allow you to connect to two different AXA Remote window openers.
- Powered from the AXA Remote power supply  
  A built in power regulator brings the 7.5 Volt power of the AXA Remote to the 3.3 Volt that the
  ESP32 needs.
- Power pass through to second window opener  
  The connector for connecting to a second window opener also delivers power, no need for a second
  power supply.
- Light sensor  
  A provided photoresistor can be soldered in place to make the firmware report light intensity.
- Easy connection to your local Wi-Fi network.  
  Implements a captive portal and the open [Improv Wi-Fi](https://www.improv-wifi.com/) standard
  via BLE to easily set up your local Wi-Fi network credentials.
- Bluetooth Proxy (PCB v0.6)  
  The firmware for PCB v0.6 can act as a
  [Bluetooth Proxy](https://esphome.io/components/bluetooth_proxy/) for Home Assistant. It can be
  turned on and off with the _Bluetooth Proxy_ switch.

## What's included

- PCB
- 40 cm RJ25 (6P6C) to JST XH connector cable  
  To connect the AXA Remote to the PCB.
- RJ25 (6P6C) connector and 3 pin female JST XH connector + contacts  
  To make your own wire for connecting a second AXA Remote.
- Light-Dependent Resistor (LDR)  
  To measure brightness.

You need to create the second cable yourself with the provided RJ25 and JST XH connectors and
your own cable. You can just use a 4 wire phone cable and only use 3 of those wires for Vin,
Ground and Data.

Because you need to drill a hole in the AXA Remote housing and not everyone might want to do
that, you need to solder on the LDR yourself. The rest of the PCB is fully assembled.

## Installation

### [Hardware Installation](Hardware%20Installation.md)

### [Wi-Fi Configuration](WiFi%20Configuration.md)

### Home Assistant configuration

After completing the Wi-Fi configuration the ESPHome integration will automatically discover the
AXA Remote PCB if the PCB is on the same network as your Home Assistant. You can then follow the
ESPHome configuration flow to add the PCB to your Home Assistant.

<img src="PCB discovered by ESPHome.png" width="50%"/>

On PCB v0.6 Home Assistant then shows a setup banner on the device page, asking whether
the PCB should act as a Bluetooth Proxy. Bluetooth is on while you set up Wi-Fi, so Improv via BLE
can be used, and is turned off once the PCB has connected to your Wi-Fi network. You can turn the
Bluetooth Proxy on or off at any time with the _Bluetooth Proxy_ switch in the device's settings.

On PCB v0.5 and older Bluetooth is only used to set up Wi-Fi, and is turned off once the PCB has
connected to your Wi-Fi network.

### Other Home Automation systems

ToDo figure out how to configure in other home automation systems. MQTT?

## Updating the firmware

When a new firmware release is available, Home Assistant shows a firmware update for the PCB
under _Settings_ → _Updates_ and on the device page. Start the update from there; the PCB then
downloads the new firmware itself and restarts.

### Installing firmware from a URL

The PCB can also install firmware from a URL with the `install_firmware` action. So nobody else
can replace the firmware, this only works after you unlock it on the PCB:

1. Hold the __Boot__ button for 5 seconds until the Status LED blinks.
2. While the Status LED blinks, go to _Developer tools_ → _Actions_ in Home Assistant, choose the
   _ESPHome: axa_remote_pcb_xxxxxx_install_firmware_ action of your PCB, enter the URL of the
   firmware and perform the action. The Status LED keeps blinking for 10 minutes, and stops when
   the install starts.

The URL must point to an `.ota.bin` firmware file, with its MD5 checksum at the same URL followed
by `.md5`. Without unlocking, Home Assistant reports that the PCB is locked.

## [Taking control of the firmware](Taking%20Control.md)

Run your own ESPHome firmware on the PCB.

### [GPIO](GPIO.md)

### [Factory Reset](Factory%20Reset.md)

## Contribution and appreciation

You can contribute to this component, or show your appreciation, in the following ways.

### Star this external component

Help other ESPHome and AXA Remote users find this external component by starring this GitHub page.
Click **⭐ Star** on the top right of the GitHub page.

### Support my work

Do you enjoy using this ESPHome component? Please consider supporting my work through one of the
following platforms, your donation is greatly appreciated and keeps me motivated:

[![GitHub Sponsors][github-shield]][github]
[![PayPal][paypal-shield]][paypal]
[![BuyMeCoffee][buymecoffee-shield]][buymecoffee]
[![Patreon][patreon-shield]][patreon]

### ESPHome support

[Book a one-hour ESPHome support session](https://buymeacoffee.com/rrooggiieerr/e/470127). I’ll
help you troubleshoot your ESPHome setup or answer your ESPHome-related questions.

What can be done in one hour:

- ESPHome walkthrough, I explain to you how ESPHome works
- Assistance setting up your ESP device
- Install and configure an ESPHome (External) Component

What takes more time:

- Support for ESPHome Component developers

### Hire me

If you would like to have an ESPHome component developed for your product or are in need of a
freelance ESP developer for your project please contact me, you can find my email address on
[my GitHub profile](https://github.com/rrooggiieerr).

[releases]: https://github.com/rrooggiieerr/esphome-axaremote/releases
[releases-shield]: https://img.shields.io/github/v/release/rrooggiieerr/esphome-axaremote?style=for-the-badge
[license]: ./LICENSE
[license-shield]: https://img.shields.io/github/license/rrooggiieerr/esphome-axaremote?style=for-the-badge
[maintainer]: https://github.com/rrooggiieerr
[maintainer-shield]: https://img.shields.io/badge/MAINTAINER-%40rrooggiieerr-41BDF5?style=for-the-badge
[paypal]: https://paypal.me/seekingtheedge
[paypal-shield]: https://img.shields.io/badge/PayPal-00457C?style=for-the-badge&logo=paypal&logoColor=white
[buymecoffee]: https://www.buymeacoffee.com/rrooggiieerr
[buymecoffee-shield]: https://img.shields.io/badge/Buy%20Me%20a%20Coffee-ffdd00?style=for-the-badge&logo=buy-me-a-coffee&logoColor=black
[github]: https://github.com/sponsors/rrooggiieerr
[github-shield]: https://img.shields.io/badge/sponsor-30363D?style=for-the-badge&logo=GitHub-Sponsors&logoColor=ea4aaa
[patreon]: https://www.patreon.com/seekingtheedge/creators
[patreon-shield]: https://img.shields.io/badge/Patreon-F96854?style=for-the-badge&logo=patreon&logoColor=white
