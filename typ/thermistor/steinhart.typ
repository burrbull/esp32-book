{{\#title ESP32 Steinhart-Hart Equation Temperature Calculation in
Rust}}

= Steinhart Hart equation
<steinhart-hart-equation>
#quote(block: true)[
\[!TIP\]

We won't use this equation in our exercise because it takes more effort
to find the A, B, and C constants. The B equation provides sufficient
accuracy for our purposes, so feel free to skip this chapter if you
prefer.
]

The Steinhart-Hart equation provides a more accurate
temperature-resistance relationship over a wide temperature range. \\\[
\= A + B R + C (R)^3 \\\]

Where: - T is the temperature in #strong[Kelvins]. (Formula to calculate
kelvin from degree Celsius, K = °C + 273.15) - R is the resistance at
temperature T in #strong[Ohms]. - A, B, and C are constants specific to
the thermistor's material, often provided by the manufacturer. For
better accuracy, you may need to calibrate and determine these values
yourself. Some datasheets provide resistance values at various
temperatures, which can also be used to calculate this.

=== Calibration
<calibration>
To determine the accurate values for A, B, and C, place the thermistor
in three temperature conditions: room temperature, ice water, and hot
water. For each condition, measure the thermistor's resistance using the
ADC value and use a reliable thermometer to record the actual
temperature. Using the resistance values and corresponding temperatures,
calculate the coefficients: - Assign A to the ice water temperature, - B
to the room temperature, and - C to the hot water temperature.

=== Calculating Steinhart-Hart Coefficients
<calculating-steinhart-hart-coefficients>
With three resistance and temperature data points, we can find the A, B
and C.

$ mat(delim: "[", 1, ln R_1, ln^3 R_1; #none; 1, ln R_2, ln^3 R_2; #none; 1, ln R_3, ln^3 R_3) mat(delim: "[", A; #none; B; #none; C) = mat(delim: "[", 1 / T_1; #none; 1 / T_2; #none; 1 / T_3) $

Where: - \\( R\_1, R\_2, R\_3 \\) are the resistance values at
temperatures \\( T\_1, T\_2, T\_3 \\).

#strong[Let's calculate the coefficients]

Compute the natural logarithms of resistances:
$ L_1 = ln R_1\,quad L_2 = ln R_2\,quad L_3 = ln R_3 $

Intermediate calculations:
$ Y_1 = 1 / T_1\,quad Y_2 = 1 / T_2\,quad Y_3 = 1 / T_3 $

$ gamma_2 = frac(Y_2 - Y_1, L_2 - L_1)\,quad gamma_3 = frac(Y_3 - Y_1, L_3 - L_1) $

So, finally:
\$\$C = \\left( \\frac{ \\gamma\_3 - \\gamma\_2 }{ L\_3 - L\_2} \\right) \\left(L\_1 + L\_2 + L\_3\\right)^{-1} \\\\
\$\$
\$\$B = \\gamma\_2 - C \\left(L\_1^2 + L\_1 L\_2 + L\_2^2\\right) \\\\
\$\$ $ A = Y_1 - (B + L_1^2 C) L_1 $

Good news, Everyone! You don't need to calculate the coefficients
manually. Simply provide the resistance and temperature values for cold,
room, and hot environments, and use the form below to determine A, B and
C

=== ADC value and Resistance Calculation
<adc-value-and-resistance-calculation>
Note: if you already have the temperature and corresponding resistance,
you can directly use the second table to input those values.

If you have the ADC value and want to calculate the resistance, use this
table to find the corresponding resistance at different temperatures. As
you enter the ADC value for each temperature, the calculated resistance
will be automatically updated in the second table.

To perform this calculation, you'll need the base resistance of the
thermistor, which is essential for determining the resistance at a given
temperature based on the ADC value.

Please note that the ADC bits may need to be adjusted if you're using a
different microcontroller. In our case, for the ESP32, the ADC
resolution is 12 bits.

Base Resistance (Ω): ADC Bits:

Environment
ADC value
Cold Water
Room Temperature
Hot Water
=== Coefficients Finder
<coefficients-finder>
Adjust the temperature by entering a value in either Fahrenheit or
Celsius; the form will automatically convert it to the other format.
Provide the resistance corresponding to each temperature, and then click
the "Calculate Coefficients" button.
Environment
Resistance (Ohms)
Temperature (°F)
Temperature (°C)
Temperature (K)
Cold Water
Room Temperature
Hot Water
Results
A: <actualA>
B: <actualB>
C: <actualC>
Calculate Coefficients
Calculate Temperature from Resistance
Now, with these coefficients, you can calculate the temperature for any
given resistance:
R (Ohms):

Calculate Temperature
Result (°C):

Result (°F):

Error: Please calculate the coefficients (A, B, C) first.
=== Rust function
<rust-function>
```rust
fn steinhart_temp_calc(
    resistance: f64, // Resistance in Ohms
    a: f64,          // Coefficient A
    b: f64,          // Coefficient B
    c: f64,          // Coefficient C
) -> Result<(f64, f64), String> {
    if resistance <= 0.0 {
        return Err("Resistance must be a positive number.".to_string());
    }

    // Calculate temperature in Kelvin using Steinhart-Hart equation:
    // 1/T = A + B*ln(R) + C*(ln(R))^3
    let ln_r = resistance.ln();
    let inverse_temperature = a + b * ln_r + c * ln_r.powi(3);

    if inverse_temperature == 0.0 {
        return Err("Invalid coefficients or resistance leading to division by zero.".to_string());
    }

    let temperature_kelvin = 1.0 / inverse_temperature;

    let temperature_celsius = temperature_kelvin - 273.15;
    let temperature_fahrenheit = (temperature_celsius * 9.0 / 5.0) + 32.0;

    Ok((temperature_celsius, temperature_fahrenheit))
}

fn main() {
    // Example inputs
     let a = 2.10850817e-3;
    let b = 7.97920473e-5;
    let c = 6.53507631e-7;
    let resistance = 10000.0;


    match steinhart_temp_calc(resistance, a, b, c) {
        Ok((celsius, fahrenheit)) => {
            println!("Temperature in Celsius: {:.2}", celsius);
            println!("Temperature in Fahrenheit: {:.2}", fahrenheit);
        }
        Err(e) => println!("Error: {}", e),
    }
}
```

=== Referemce
<referemce>
- #link("https://www.thinksrs.com/downloads/programs/therm%20calc/ntccalibrator/ntccalculator.html")[Thermistor Calculator]
- #link("https://www.servo.jp/member/admin/document_upload/AN144-Thermistor-Steinhart-Hart-Coefficients.pdf")[Thermistor Steinhart-Hart Coefficients for Calculating Motor Temperature]
- #link("https://www.thinksrs.com/downloads/PDFs/ApplicationNotes/LDC%20Note%204%20NTC%20Calculatorold.pdf")[Calibrate Steinhart-Hart Coefficients for Thermistors]
- #link("https://www.instructables.com/ESP32-NTP-Temperature-Probe-Cooking-Thermometer-Wi/")[Cooking Thermometer With Steinhart-Hart Correction]
