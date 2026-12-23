#!/bin/sh
# T31N JXH63P board defaults, run once per overlay by S30customizer, so a
# factory reset (firstboot) applies them again. Pins are the stock firmware's:
# moto_drv.ko motor_st1..4 (pan 53 52 54 51, tilt 57 58 60 62) and the IR-cut
# pair 49/50 from ambarella_test's board table.
# Name the sensor, so load_ingenic does not depend on probing for it.
fw_printenv -n sensor >/dev/null 2>&1 || fw_setenv sensor jxh63p
fw_printenv -n ptz_gpio >/dev/null 2>&1 || fw_setenv ptz_gpio "53 52 54 51 57 58 60 62"
# A pulse on 49 puts the filter in (day), on 50 takes it out; majestic pulses pin2
# for day.
cli -s .nightMode.irCutPin1 50
cli -s .nightMode.irCutPin2 49
# Two frame buffers, to go with the ISP parameters in load_ingenic (no tearing).
cli -s .isp.blkCnt 2
# Lamps: IR on 59, white on 45 (left to the user). Day/night goes by the picture:
# the stock light sensor input (ADC 0) reads full scale on this unit, covered or not.
cli -s .nightMode.backlightPin 59
cli -s .nightMode.whiteLightPin 45
cli -s .nightMode.whiteLight manual
cli -s .nightMode.lightMonitor true
# The exposure never reports "at its limit" here, so night goes by gain. Day is
# offered at 5x and majestic then checks it with the IR lamp down: about 3x in a
# lit room, 15x in the dark.
cli -s .nightMode.autoNightGain 10
cli -s .nightMode.autoDayGain 5
# The sensor sits upside down in the housing; the web page turns the PTZ buttons
# along with the picture, which leaves pan the wrong way round.
cli -s .image.mirror true
cli -s .image.flip true
fw_printenv -n ptz_control >/dev/null 2>&1 || fw_setenv ptz_control gpio
fw_printenv -n ptz_invert >/dev/null 2>&1 || fw_setenv ptz_invert pan
# Speaker amplifier enable, active low. Microphone and speaker stay off until
# turned on in the settings.
cli -s .audio.speakerPin 63
cli -s .audio.speakerPinInvert true
