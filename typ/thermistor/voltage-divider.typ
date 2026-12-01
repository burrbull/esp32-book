{{\#title Understanding NTC Thermistors in a Voltage Divider Circuit}}

= NTC and Voltage Divider
<ntc-and-voltage-divider>
I have created a circuit on the Falstad website, and you can download
the
#link("./voltage-divider-thermistor.circuitjs.txt")[voltage-divider-thermistor.circuitjs.txt]
file to import and experiment with. This setup is similar to what we
covered in the
#link("../core-concepts/voltage-divider.md")[Voltage divider] chapter.
If you haven't gone through that section, I highly recommend completing
the theory there before continuing.

This circuit includes a 10kΩ thermistor(R2) with a resistance of 10kΩ at
25°C. The input voltage \\( V\_{in} \\) is set to 3.3V.

#strong[Note:] When you create this voltage divider with the
microcontroller, the ADC peripheral will convert the Vout to a digital
value.

=== Themistor at 25°C
<themistor-at-25c>
The thermistor has a resistance of 10kΩ at 25°C, resulting in an output
voltage (\\( V\_{out} \\)) of 1.65V.

== Thermistor at 38°C
<thermistor-at-38c>
The thermistor's resistance decreases due to its negative temperature
coefficient, altering the voltage divider's output.

== Thermistor at 10°C
<thermistor-at-10c>
The thermistor's resistance increases, resulting in a higher output
voltage (\\( V\_{out} \\)).

These are for illustration purposes only; measurements in your
thermistor may not be exactly the same.
