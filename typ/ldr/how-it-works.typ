{{\#title How LDR Works in a Voltage Divider Circuit}}

= How LDR works?
<how-ldr-works>
We have already given an introduction to what an LDR is. Let me repeat
it again: an LDR changes its resistance based on the amount of light
falling on it. The brighter the light, the lower the resistance, and the
dimmer the light, the higher the resistance.

Dracula: Think of the LDR as Dracula. In sunlight, he gets weaker (just
like the resistance gets lower). But in the dark, he gets stronger (just
like the resistance gets higher).

We will not cover what kind of semiconductor materials are used to make
an LDR, nor why it behaves this way in depth. I recommend you read this
#link("https://www.elprocus.com/ldr-light-dependent-resistor-circuit-and-working/")[article]
and do further research if you are interested.

=== Example output for full brightness
<example-output-for-full-brightness>
The resistance of the LDR is low when exposed to full brightness,
causing the output voltage(\\( V\_{out} \\)) to be significantly lower.

=== Example output for low light
<example-output-for-low-light>
With less light, the resistance of the LDR increases and the output
voltage increase.

=== Example output for full darkness
<example-output-for-full-darkness>
In darkness, the LDR's resistance is high, resulting in a higher output
voltage (\\( V\_{out} \\)).

== Simulation of LDR in Voltage Divider
<simulation-of-ldr-in-voltage-divider>
You can adjust the brightness value and observe how the resistance of R2
(which is the LDR) changes. Also, you can watch how the \\( V\_{out} \\)
voltage changes as you increase or decrease the brightness.

Input Voltage (Vin): Resistor R1 (Ω): Brightness: 50<brightnessValue>%
Formula: ( V\_ = V\_ )
Filled Formula: Vout = 3.3 × 999 / (10000 + 999)
Output Voltage (Vout): 0.25 V
=== Circuitjs
<circuitjs>
The above diagrams are i created using the Falstad website. You can
import the circuit file I created,
#link("./voltage-divider-ldr.circuitjs.txt")[`voltage-divider-ldr.circuitjs.txt`],
import into the #link("https://www.falstad.com/circuit/")[Falstad site]
and play around.
