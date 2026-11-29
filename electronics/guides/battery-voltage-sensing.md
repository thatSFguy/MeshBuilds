# Battery voltage sensing (ProMicro nRF52840)

Add a resistor divider so the firmware can read battery voltage.

## Wiring

Two 1 MΩ resistors in a voltage divider:

| Resistor | From | To |
|---|---|---|
| R1 | Battery + (B+) | P0.31 |
| R2 | Battery − (B− / GND) | P0.31 |

## Calibration

In the firmware's power settings, set the ADC multiplier to around **2.3**, then use the calculator to fine-tune it against a multimeter reading.
