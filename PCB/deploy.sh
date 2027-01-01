#!/bin/sh
#
# Shell script to deploy a bunch of PCBs with the latest firmware for PCB v0.6 and newer.
#

if [ "$1" != "" ]; then
	PORT=$1
else
	PORT=`ls -tr /dev/tty.* | tail -n 1`
fi

# Download latest firmware to temp file
TMPFILE=`mktemp`
FIRMWARE_URL=https://rrooggiieerr.github.io/esphome-axaremote/firmware/axa-remote-pcb-v0.6-esp32.factory.bin
# --fail stops on an HTTP error, so an error page is never flashed
if ! curl -L --fail -o "$TMPFILE" "$FIRMWARE_URL"; then
	echo "Failed to download $FIRMWARE_URL, has the release been built yet?"
	rm "$TMPFILE"
	exit 1
fi

# Check the download against the MD5 checksum the release publishes next to it
EXPECTED_MD5=`curl -L --fail -s "$FIRMWARE_URL.md5"`
ACTUAL_MD5=`md5 -q "$TMPFILE" 2>/dev/null || md5sum "$TMPFILE" | cut -d ' ' -f 1`
if [ -z "$EXPECTED_MD5" ] || [ "$EXPECTED_MD5" != "$ACTUAL_MD5" ]; then
	echo "Checksum of $FIRMWARE_URL doesn't match"
	rm "$TMPFILE"
	exit 1
fi

# Create and activate Python virtual environment
mkdir -p ~/.venv/esphome
python3.13 -m venv ~/.venv/esphome
source ~/.venv/esphome/bin/activate

while true; do
	read -n 1 -s -r -p "Press Q to quit or connect PCB to $PORT and any other key to flash a new PCB" RESPONSE
	if [ "$RESPONSE" == "q" ] || [ "$RESPONSE" == "Q" ]; then
		break
	fi

	# Erase ESP32
	esptool --port "$PORT" --chip esp32 erase-flash

	# Flash firmware
	esptool --port "$PORT" --baud 921600 write-flash 0x00 "$TMPFILE"
done

# Deactivate Python virtual environment
deactivate

# Delete temp file
rm "$TMPFILE"
