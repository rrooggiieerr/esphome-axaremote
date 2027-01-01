## Factory resetting the firmware

A factory reset erases the settings stored in the ESP32 and restarts the PCB. This will not restore the default
firmware if you have updated the firmware with your own version.

The factory reset erases:

- The Wi-Fi credentials
- The API encryption key that Home Assistant set on the PCB
- The calibrated close duration of the window openers
- The state of the _Bluetooth Proxy_ switch (PCB v0.6 and newer)

Afterwards the PCB behaves like a new one: set up Wi-Fi again, see [Wi-Fi Configuration](WiFi%20Configuration.md),
and add the PCB to Home Assistant again. If the PCB is still in Home Assistant, remove it there first.

A factory reset is also the way out when Home Assistant can no longer connect to the PCB because it lost the API
encryption key, for example after reinstalling Home Assistant without a backup.

ToDo photo of Boot button.

To reset press the __Boot__ button in the following sequence:

On for 2 second  
Off for 1 second  
On for 2 second  
Off for 1 second  
On for 5 seconds  

If successful the Status LED will flash five times.
