#!/usr/bin/env python3
import subprocess
import signal
import sys
import time
from gpiozero import Button, OutputDevice

# initialize pins (BCM numbering)
powerPin = 26
powerenPin = 27

# power enable signal
power_en = OutputDevice(powerenPin, initial_value=True)

# power button (active low, internal pull-up)
power_btn = Button(powerPin, pull_up=True, bounce_time=0.1)

_shutting_down = False

def poweroff():
	global _shutting_down
	if _shutting_down:
		return
	_shutting_down = True
	subprocess.run(["killall", "emulationstation"], check=False)
	subprocess.run(["killall", "emulationstatio"], check=False)  # RetroPie 4.6
	time.sleep(5)
	subprocess.run(["shutdown", "-h", "now"], check=False)

def shutdown_handler(signum, frame):
	power_btn.close()
	power_en.close()
	sys.exit(0)

if __name__ == "__main__":
	signal.signal(signal.SIGTERM, shutdown_handler)
	signal.signal(signal.SIGINT, shutdown_handler)
	power_btn.when_pressed = poweroff
	signal.pause()
