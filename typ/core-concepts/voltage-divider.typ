{{\#title Voltage Divider Explained for Embedded Rust and ESP32
Projects}}

= Voltage Divider
<voltage-divider>
A #strong[voltage divider] is a simple circuit that reduces an input
voltage \\( V\_{in} \\) to a lower output voltage \\( V\_{out} \\) using
two series resistors. The resistor connected to the input voltage \\(
V\_{in} \\) is called \\( R\_{1} \\), and the other resistor is \\(
R\_{2} \\). The output voltage \\( V\_{out} \\) is taken from the
junction between \\( R\_{1} \\) and \\( R\_{2} \\), producing a fraction
of \\( V\_{in} \\).

== Circuit
<circuit>

The output voltage (Vout) is calculated using this formula:

\\\[ V\_{out} = V\_{in} \\\]

=== Example Calculation for \\( V\_{out} \\)
<example-calculation-for-v_out>
Given: - \\( V\_{in} = 3.3V \\) - \\( R\_1 = 10 k\\) - \\( R\_2 = 10
k\\)

Substitute the values:

\\\[ V\_{out} = 3.3V = 3.3V = 3.3V = 1.65V \\\]

The output voltage \\( V\_{out} \\) is 1.65V.

```rust,editable
fn main() {
    // You can edit the code
    // You can modify values and run the code 
    let vin: f64 = 3.3;
    let r1: f64 = 10000.0;
    let r2: f64 = 10000.0;

    let vout = vin * (r2 / (r1 + r2));

    println!("The output voltage Vout is: {:.2} V", vout);
}
```

== Use cases
<use-cases>
Voltage dividers are used in applications like potentiometers, where the
resistance changes as the knob is rotated, adjusting the output voltage.
They are also used to measure resistive sensors such as light sensors
and thermistors, where a known voltage is applied, and the
microcontroller reads the voltage at the center node to determine sensor
values like temperature.

== Voltage Divider Simulation
<voltage-divider-simulation>
Input Voltage (Vin):

Resistor R1 (Ω):

Resistor R2 (Ω):

Formula: Vout = Vin × (R2 / (R1 + R2))
Filled Formula: Vout = 3.3 × (10000 / (10000 + 10000))
Output Voltage (Vout): 1.65 V
== Simulator in Falstad website
<simulator-in-falstad-website>
I used the website #link("https://www.falstad.com/circuit/") to create
the diagram. It's a great tool for drawing circuits. You can download
the file I created,
#link("./voltage-divider.circuitjs.txt")[`voltage-divider.circuitjs.txt`],
and import it to experiment with the circuit.
