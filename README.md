# HP Elitebook 840 G5 Calling Buttons

This is the hp-wmi kernel module, but with my hp's calling buttons. I just wanted these LEDs working for so dam long.

I've never done C/C++, so this will likely break your machiene. **Use at your own risk!**

I'm stealing a lot of this from https://github.com/pelrun/hp-omen-linux-module/, tysm!


Also, since I do not know how to write C, A lot of this was written with the power of Github Copilot, maybe later i'll rewrite it better & w/o AI. Sorry (._.) (feel free to rewrite this!)

I no longer use this laptop on a daily basis so this probably wont be maintained at all

Installation is the same as the github link above.

## Some technical details
iirc, I managed to figure out the details mostly without AI, but it's simple enough.
Data sent:

Byte 0: Bits
    Bit 0 = CallAnswerState
    Bit 1 = CallEndDeclineState
    Bit 2 = SharePresentState
    Bits 3–7 = unused (set to 0)

Byte 1: Bits
    Bits 0–1 = LedState (value from 0 to 3)
    Bits 2–7 = unused

Byte 2: FrequencyUnit (0–255)

Method is 0x2000e, with command type of 2 (write)
