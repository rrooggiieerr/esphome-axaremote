# GPIO

PCB revisions 0.4 and newer provide additional GPIO. You can use these GPIO to
your own liking for additional sensors.

## v0.4

For revision 0.4 GPIO4, GPIO5, GPIO18, GPIO19 and GPIO21 are exposed.

## v0.5 and newer

Revision 0.5 and newer expose GPIO12, GPIO13, GPIO14, GPIO15, GPIO25, GPIO26,
GPIO27 and GPIO32 at the bottom of the prototype board. The prototype board also
has 4 3.3 Volt pads on the left side and 4 Ground pads on the right side, and the
inner 3 x 8 pads are not connected and available for your own components.

GPIO12 and GPIO15 are strapping pins of the ESP32. GPIO12 must not be high while the
PCB starts, otherwise the ESP32 doesn't boot. GPIO15 low while the PCB starts turns
off the boot messages on the serial port.

## Using the GPIO

To use a GPIO, take control of the firmware and add your sensor to your own
configuration, see [Taking control of the firmware](Taking%20Control.md).
