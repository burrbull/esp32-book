{{\#title Converting ADC Values to Thermistor Resistance in Rust}}

= ADC to Resistance
<adc-to-resistance>
When setting up the thermistor with the ESP32, we don't get the
thermistor's resistance directly. Instead, we receive an ADC value
(refer to the #link("../core-concepts/adc/index.md")[ADC] chapter). We
need resistance value from the adc value for the thermistor temperature
calculation(that will be discussed in the next chapters).

We will use this formula to calculate the resistance value from the ADC
reading.

\\\[ R\_2 = R\_1 \( ) \\\]

Where: - #strong[R2]: The resistance value of the thermistor that we
need to calculate - #strong[R1]: The value of the resistor connected in
series with the thermistor (typically 10kΩ) - #strong[ADC\_MAX]: The
maximum ADC value, 4095 (\\( 2^{12} - 1 \\)) for a 12-bit ADC -
#strong[adc\_value]: The value read from the ADC

=== Rust Function
<rust-function>
```rust

const ADC_MAX: f64 = 4095.0;
const R1_RES: f64 = 10_000.0; 

const fn adc_to_resistance(adc_value: f64) -> f64 {
    let x: f64 = adc_value/(ADC_MAX - adc_value);
    R1_RES * x
}

fn main() {
    let adc_value = 2000; // Our example ADC value;

    let r2 = adc_to_resistance(adc_value as f64);
    println!("Calculated Resistance (R2): {} Ω", r2);
}
```

#strong[Note:]

If you connected the thermistor to power supply instead of GND. You will
need opposite. since thermistor becomes R1.

\\\[ R\_1 = {R\_2} \( - 1) \\\]
