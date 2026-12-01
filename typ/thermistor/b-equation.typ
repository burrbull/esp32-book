{{\#title ESP32 Thermistor B Equation Temperature Calculation in Rust}}

= B Equation
<b-equation>
The B equation is simpler but less precise. \\\[ = + \( ) \\\]

Where:

- T is the temperature in #strong[Kelvin].
- \\( T\_0 \\) is the reference temperature (usually 298.15K or 25°C),
  where the thermistor's resistance is known (typically 10kΩ).
- R is the #strong[resistance] at temperature T.
- \\( R\_0 \\) is the #strong[resistance] at the reference temperature
  \\( T\_0 \\) (often 10kΩ).
- B is the #strong[B-value] of the thermistor.

The B value is a constant usually provided by the manufacturer. It
depends on the material and construction of the thermistor and describes
how its resistance changes with temperature over a specified temperature
range. You can also calculate the B value yourself by measuring the
thermistor's resistance at two known temperatures.

#strong[Example Calculation:]

Given: - Reference temperature \\( T\_0 = 298.15K \\) (i.e., 25°C +
273.15 to convert to Kelvin) - Reference resistance \\( R\_0 = 10k\\) -
B-value B = 3950 (typical for many thermistors) - Measured resistance at
temperature T: 10475Ω

=== Step 1: Apply the B-parameter equation
<step-1-apply-the-b-parameter-equation>
Substitute the given values:

\\\[ = + \( ) \\\]

\\\[ = 0.003354016 + \(1.0475) \\\]

\\\[ = 0.003354016 + (0.000011748) \\\]

\\\[ = 0.003365764 \\\]

=== Step 2: Calculate the temperature (T)
<step-2-calculate-the-temperature-t>
\\\[ T = = 297.10936358 (Kelvin) \\\]

Convert to Celsius:

\\\[ T\_{Celsius} = 297.10936358 - 273.15 °C \\\]

=== Result:
<result>
The temperature corresponding to a resistance of 10475Ω is approximately
#strong[23.96°C].

=== Rust function
<rust-function>
```rust
const fn kelvin_to_celsius(kelvin: f64) -> f64 {
    kelvin - 273.15
}

const fn celsius_to_kelvin(celsius: f64) -> f64 {
    celsius + 273.15
}

const REF_RES: f64 = 10_000.0; // Reference resistance in ohms (10kΩ)
const REF_TEMP: f64 = 25.0;  // Reference temperature 25°C
const REF_TEMP_K: f64 = celsius_to_kelvin(REF_TEMP); // T0

fn calculate_temperature(current_res: f64, b_val: f64) -> f64 {
    let ln_value = (current_res/REF_RES).ln();
    // let ln_value = libm::log(current_res / ref_res); // use this crate for no_std
    let inv_t = (1.0 / REF_TEMP_K) + ((1.0 / b_val) * ln_value);
    1.0 / inv_t
}


const B_VALUE: f64 = 3950.0;
const V_IN: f64 = 3.3; // Input voltage

fn main() {
    let r = 9546.0; // Measured resistance in ohms
    
    let temperature_kelvin = calculate_temperature(r, B_VALUE);
    let temperature_celsius = kelvin_to_celsius(temperature_kelvin);
    println!("Temperature: {:.2} °C", temperature_celsius);
}
```
