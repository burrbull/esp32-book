{{\#title ESP32 LEDC PWM Controller Explained | impl Rust for ESP32
Book}}

= LED PWM Controller(LEDC)
<led-pwm-controllerledc>
The ESP32 has LED PWM Controller(LEDC) that generates PWM signals for
controlling LEDs(example, dimming effect). However, its functionality
isn't limited to LEDs;you can use it for other applications as well. If
you are not familiar with PWM(Pulse Width Modulation), i recommend you
to check intro to the PWM #link("./index.md")[here].

The LEDC includes 16 independent PWM generators and supports a maximum
PWM duty cycle resolution of 20 bits. The 16 PWM channels further
classified into two types: 8 high speed channel and 8 low speed
channels.

#quote(block: true)[
\[!Note\] #strong[High vs Low Speed channels] : High-speed channels use
hardware to automatically adjust the PWM duty cycle in a glitch-free
manner, ensuring smooth operation. In contrast, low-speed channels rely
on software to manually adjust the duty cycle.
]

The PWM controller can automatically increase or decrease the duty cycle
gradually, allowing for smooth fades without using the processor.

== Clock Source
<clock-source>
A clock source in a microcontroller is like the heartbeat of the system.
It gives the microcontroller a regular "tick", which helps it keep track
of time and coordinate all its tasks. In the ESP32, you can use
different clock sources to manage the timers.

Image is taken from the ESP32 technical reference manual

There are four high-speed clock modules available, which can be assigned
to the high-speed channels. The high-speed timer modules in the ESP32
can be clocked by sources such as REF\_TICK or APB\_CLK. In the esp-hal
Rust library, these timers are represented by the timer::Number enum,
which includes `Timer0`, `Timer1`, `Timer2`, and `Timer3`.

There are also four low-speed clock modules available, which can be
assigned to the low-speed channels. These low-speed timers can be
clocked from either REF\_TICK or SLOW\_CLOCK. The SLOW\_CLOCK source can
be either the APB\_CLK (80 MHz) or the 8 MHz internal oscillator, with
the selection between these sources managed by the LEDC\_APB\_CLK\_SEL
setting.

The esp-hal also defines two enums: one for the high-speed clock source
(`HSClockSource`) and another for the low-speed clock source
(`LSClockSource`). Currently, both enums have a single entry, `APBClk`.

For more details, refer to the LED PWM Controller (LEDC) chapter in the
#link("https://www.espressif.com/sites/default/files/documentation/esp32_technical_reference_manual_en.pdf#ledpwm")[ESP32 Technical Reference Manual].

== Calculating PWM Duty Resolution
<calculating-pwm-duty-resolution>
In the ESP-HAL, we need to specify both the duty resolution and the
frequency when configuring the timer object. Therefore, it's important
to understand how to calculate the duty resolution from a desired
frequency and how to determine the frequency based on a given duty
resolution.

These are the formulas taken from the ESP32 technical reference manual
but the variable names are simplified.

=== Formula for PWM Signal Frequency
<formula-for-pwm-signal-frequency>
The frequency of the PWM signal \\( f\_{} \\) can be calculated using
the following formula:

\\\[ f\_{} = \\\]

Where: - \\( f\_{} \\) is the frequency of the clock source for the PWM
timer (e.g., APB\_CLK, RC\_FAST\_CLK, REF\_TICK). - \\( \\) is the
division factor for the clock source. - \\( \\) is the duty resolution
in bits.

=== PWM Duty Resolution Formula
<pwm-duty-resolution-formula>
This is the formula derived from the previous formula to calculate the
desired duty resolution. \\\[ = \_2 \( ) \\\]

This formula gives the duty resolution in bits, which represents the
number of discrete levels available for the duty cycle of the PWM
signal.

=== Calculating the Highest Resolution
<calculating-the-highest-resolution>
The #strong[highest resolution] is achieved when the clock divisor (\\(
\\)) is set to 1, meaning no division is applied to the clock. It is
calculated as:

\\\[ = \_2 \( ) \\\]

This calculation gives the maximum number of bits that can be used for
the duty cycle at a given clock frequency and PWM signal frequency.

==== Example:
<example>
For a 1 kHz PWM signal with an APB\_CLK of 80 MHz:

\\\[ = \_2 \( ) = \_2(80,000) \\\]

Thus, the highest resolution for a 1 kHz PWM signal using an 80 MHz
clock is #strong[16 bits].

=== Calculating the Lowest Resolution
<calculating-the-lowest-resolution>
The division factor ranges from 1 ∼ 1023, as per the datasheet. The
#strong[lowest resolution] is calculated when the clock divisor is at
its maximum value. In this case, the clock divisor is \\( 1023 + \\).
The lowest resolution is calculated as:

\\\[ = \_2 \( ) \\\]

This calculation gives the minimum number of bits required for the duty
cycle control at the specified PWM signal frequency.

==== Example:
<example-1>
For the same 1 kHz PWM signal with the APB\_CLK at 80 MHz:

\\\[ = \_2 \( ) = \_2 \( ) \\\]

Thus, the lowest resolution for a 1 kHz PWM signal using an 80 MHz clock
is #strong[7 bits].

=== Commonly-used PWM Frequencies and Resolutions
<commonly-used-pwm-frequencies-and-resolutions>
This table is from the datasheet, summarizes the highest and lowest
resolutions for common PWM frequencies with different clock sources:

#figure(
  align(center)[#table(
    columns: (18.37%, 19.39%, 31.63%, 30.61%),
    align: (auto,auto,auto,auto,),
    table.header([#strong[Clock Source]], [#strong[PWM
      Frequency]], [#strong[Highest Resolution (bits)]], [#strong[Lowest
      Resolution (bits)]],),
    table.hline(),
    [#strong[APB\_CLK (80 MHz)]], [1 kHz], [16], [7],
    [#strong[APB\_CLK (80 MHz)]], [5 kHz], [13], [4],
    [#strong[APB\_CLK (80 MHz)]], [10 kHz], [12], [3],
    [#strong[RC\_FAST\_CLK (8 MHz)]], [1 kHz], [12], [3],
    [#strong[RC\_FAST\_CLK (8 MHz)]], [2 kHz], [11], [2],
    [#strong[REF\_TICK (1 MHz)]], [1 kHz], [9], [1],
  )]
  , kind: table
  )
