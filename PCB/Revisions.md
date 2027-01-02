# PCB Revisions

Over the course of this project I have developed various revisions of the PCB, each version improving on the previous one.

## v0.1

This revision never made it outside the lab, it didn't fit in the battery compartment and was missing a crucial resistor.

## v0.2

This revision also never made it outside the lab. It fitted the battery compartment but was still missing a crucial resistor.

![PCB v0.2](PCB%20v0.2.jpg)

## v0.3

This version used an off-the-shelf buck converter from AliExpress and was totally hand soldered. 3 of them made it out of the lab including one with a bodge wire.

![PCB v0.3](PCB%20v0.3.jpg)

## v0.4

This version has the LIN converters reconfigured. It is almost entirely populated by the PCB factory, only the ESP32 and 2 passives were hand soldered. It has 5 GPIO exposed that can be used for additional sensors.

The GPIO exposed are GPIO4, GPIO5, GPIO18, GPIO19 and GPIO21.

![PCB v0.4](PCB%20v0.4.jpg)

## v0.5

This version has the board redesigned to make space for a prototype board and 8 GPIO exposed.

The left side of the prototype board has 4 3.3 Volt pads and 4 Ground pads on the right side. At the bottom the GPIOs GPIO12, GPIO13, GPIO14, GPIO15, GPIO25, GPIO26, GPIO27 and GPIO32 are exposed and the inner 3 x 8 pads are not connected and available for your own components.

![PCB v0.5](PCB%20v0.5.jpg)

Due to a bug in the PCB design software I used the labels for the Boot and Reset buttons as well as the Power and Status LED are missing from the silkscreen. The locations of these labels are added to the above image in yellow.

## v0.6

This version has an efficient buck converter instead of the voltage regulator of v0.5 and older. It uses less power and stays cooler.

The labels for the Boot and Reset buttons and the Power and Status LEDs are on the front silkscreen.
