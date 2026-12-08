#import "../../config.typ": *

= Voltage Divider

A *voltage divider* is a simple circuit that reduces an input
voltage $V_(i n)$ to a lower output voltage $V_(o u t)$ using
two series resistors.
The resistor connected to the input voltage $V_(i n)$ is called $R_1$,
and the other resistor is $R_2$. The output voltage $V_(o u t)$ is taken from the
junction between $R_1$ and $R_2$, producing a fraction
of $V_(i n)$.

== Circuit


The output voltage ($V_(o u t)$) is calculated using this formula:
$
  V_(o u t) = V_(i n) times R_2 / (R_1 + R_2)
$

=== Example Calculation for $V_(o u t)$

Given:
- $V_(i n) = 3.3V$
- $R_1 = 10 k Omega$
- $R_2 = 10 k Omega$

Substitute the values:
$
  V_(o u t) = 3.3V times (10 k Omega) / (10 k Omega + 10 k Omega) = 3.3V times 10 / 20 = 3.3V times 0.5 = 1.65V
$

The output voltage $V_(o u t)$ is 1.65V.

```rust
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

Voltage dividers are used in applications like potentiometers, where the
resistance changes as the knob is rotated, adjusting the output voltage.
They are also used to measure resistive sensors such as light sensors
and thermistors, where a known voltage is applied, and the
microcontroller reads the voltage at the center node to determine sensor
values like temperature.

== Voltage Divider Simulation
#if tgt == "html" {
    html.style("
canvas {
    border: 1px solid #ccc;
    margin-top: 20px;
    background:white;
}
")
    html.elem("label", attrs: ("for": "vin"))[Input Voltage ($V_(i n)$):]
    html.elem("input", attrs: (type: "number", id: "vin", step: "0.01", value: "3.3", oninput: "updateAndCalculate()"));html.br();html.br()

    html.elem("label", attrs: ("for": "r1"))[Resistor $R_1$ ($Omega$):]
    html.elem("input", attrs: (type: "number", id: "r1", step: "1", value: "10000", oninput: "updateAndCalculate()"));html.br();html.br()

    html.elem("label", attrs: ("for": "r2"))[Resistor $R_2$ ($Omega$):]
    html.elem("input", attrs: (type: "number", id: "r2", step: "1", value: "10000", oninput: "updateAndCalculate()"));html.br();html.br()

    html.p(class: "formula", id: "formula")[
        Formula: $V_(o u t) = V_(i n) times (R_2 slash (R_1 + R_2))$
    ]
    html.p(class: "formula", id: "filledFormula")[
        Filled Formula: $V_(o u t) = 3.3 times (10000 slash (10000 + 10000))$
    ]
    html.p(id: "result")[Output Voltage ($V_(o u t)$): 1.65 V]

    html.canvas(id: "circuitCanvas", width: 600, height: 400)
}

== Simulator in Falstad website

I used the website #link("https://www.falstad.com/circuit/") to create
the diagram. It's a great tool for drawing circuits. You can download
the file I created,
#link("./voltage-divider.circuitjs.txt")[`voltage-divider.circuitjs.txt`],
and import it to experiment with the circuit.

#if tgt == "html" {
    html.script("
    function updateAndCalculate() {
        updateFormula();
        calculateVoltage();
        drawCircuit();
    }

    function updateFormula() {
        const vin = parseFloat(document.getElementById('vin').value) || 0;
        const r1 = parseFloat(document.getElementById('r1').value) || 0;
        const r2 = parseFloat(document.getElementById('r2').value) || 0;

        document.getElementById('filledFormula').textContent = 
            `Filled Formula: Vout = ${vin} × (${r2} / (${r1} + ${r2}))`;
    }

    function calculateVoltage() {
        const vin = parseFloat(document.getElementById('vin').value);
        const r1 = parseFloat(document.getElementById('r1').value);
        const r2 = parseFloat(document.getElementById('r2').value);

        if (isNaN(vin) || isNaN(r1) || isNaN(r2) || r1 <= 0 || r2 <= 0) {
            document.getElementById('result').textContent = 
                \"Please enter valid positive numbers for all fields.\";
            return;
        }

        const vout = vin * (r2 / (r1 + r2));
        document.getElementById('result').textContent = 
            `Output Voltage (Vout): ${vout.toFixed(2)} V`;
    }

    function drawZigZagResistor(ctx, x, y, width, height) {
        const segments = 6;
        const step = height / segments;
        const segmentWidth = width / 2;

        ctx.beginPath();
        ctx.moveTo(x, y);

        for (let i = 0; i < segments; i++) {
            const offset = (i % 2 === 0) ? segmentWidth : -segmentWidth;
            ctx.lineTo(x + offset, y + step * (i + 1));
        }

        const finalOffset = (segments % 2 === 0) ? segmentWidth : -segmentWidth;
        ctx.lineTo(x + 1, y + height + 4);
        ctx.lineWidth = 2;
        ctx.stroke();
    }

    function drawGroundSymbol(ctx, x, y) {
        const lineSpacing = 5;
        const topLineWidth = 20;

        ctx.beginPath();
        ctx.moveTo(x - topLineWidth / 2, y);
        ctx.lineTo(x + topLineWidth / 2, y);
        ctx.stroke();

        const middleLineWidth = topLineWidth * 0.6;
        ctx.beginPath();
        ctx.moveTo(x - middleLineWidth / 2, y + lineSpacing);
        ctx.lineTo(x + middleLineWidth / 2, y + lineSpacing);
        ctx.stroke();

        const bottomLineWidth = middleLineWidth * 0.6;
        ctx.beginPath();
        ctx.moveTo(x - bottomLineWidth / 2, y + 2 * lineSpacing);
        ctx.lineTo(x + bottomLineWidth / 2, y + 2 * lineSpacing);
        ctx.stroke();
    }

    function drawCircuit() {
        const canvas = document.getElementById('circuitCanvas');
        const ctx = canvas.getContext('2d');
        const vin = parseFloat(document.getElementById('vin').value) || 0;
        const r1 = parseFloat(document.getElementById('r1').value) || 0;
        const r2 = parseFloat(document.getElementById('r2').value) || 0;
        const vout = vin * (r2 / (r1 + r2)) || 0;

        ctx.clearRect(0, 0, canvas.width, canvas.height);

        ctx.fillStyle = 'black';
        ctx.font = '16px Arial';
        ctx.fillText(`V_in: ${vin.toFixed(2)} V`, 35, 94);
        ctx.beginPath();
        ctx.moveTo(100, 100);
        ctx.lineTo(150, 100);
        ctx.stroke();

        ctx.moveTo(130, 100);
        ctx.lineTo(170, 100);
        ctx.stroke();

        ctx.beginPath();
        ctx.moveTo(170, 100);
        ctx.lineTo(170, 130);
        ctx.stroke();

        ctx.fillText(`R1: ${r1} Ω`, 200, 155);
        drawZigZagResistor(ctx, 170, 130, 23, 40);

        ctx.beginPath();
        ctx.moveTo(170, 175);
        ctx.lineTo(170, 230);
        ctx.stroke();

        ctx.fillText(`R2: ${r2} Ω`, 200, 256);
        drawZigZagResistor(ctx, 170, 230, 20, 40);

        ctx.beginPath();
        ctx.moveTo(170, 275);
        ctx.lineTo(170, 300);
        ctx.stroke();
        ctx.fillText('Ground', 160, 330);

        drawGroundSymbol(ctx, 170, 300);

        ctx.beginPath();
        ctx.moveTo(170, 200);
        ctx.lineTo(270, 200);
        ctx.stroke();
        ctx.fillText(`V_out: ${vout.toFixed(2)} V`, 280, 203);
    }

    updateAndCalculate();
    ")
}