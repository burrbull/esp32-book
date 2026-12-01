{{\#title PWM Explained for Beginners with ESP32 and Embedded Rust}}

= Pulse Width Modulation (PWM)
<pulse-width-modulation-pwm>
In this section, we will explore what is PWM and why we need it.

== Digital vs Analog
<digital-vs-analog>
In a digital circuit, signals are either high (such as 5V or 3.3V) or
low (0V), with no in-between values. These two distinct states make
digital signals ideal for computers and digital devices, as they're easy
to store, read, and transmit without losing accuracy.

Analog signals, however, can vary continuously within a range, allowing
for any value between a High and Low voltage. This smooth variation is
valuable for applications requiring fine control, such as adjusting
audio volume or light brightness.

Devices like servo motors and LEDs(for dimming effect) often need
gradual, precise control over voltage, which analog signals provide
through their continuous range.

Microcontrollers use PWM to bridge this gap.

== What is PWM?
<what-is-pwm>
PWM stands for #strong[Pulse Width Modulation], creates an analog-like
signal by rapidly pulsing a digital signal on and off. The average
output voltage, controlled by adjusting the pulse's high duration or
"duty cycle," can simulate a continuous analog level.

== Duty Cycle
<duty-cycle>
The #strong[duty cycle] is the percentage of time a signal is "on"
during one complete cycle.

For example: - 100% duty cycle means the signal is always on. - 50% duty
cycle means the signal is on half the time and off half the time. - 0%
duty cycle means the signal is always off.

Here is the interactive simulation. Use the sliders to adjust the duty
cycle and frequency, and watch how the pulse width and LED brightness
change. The upper part of the square wave represents when the signal is
high (on). The lower part represents when the signal is low(off)

#block[
#block[
] <ledBody>
#block[
]
#block[
]
]
#block[
Duty Cycle (%): 50<dutyCycleValue>%

]
#block[
Frequency (Hz):

]
If you change the duty cycle from "low to high" and "high to low" in the
simulation, you should notice the LED kind of giving a dimming effect.

== Period and Frequency
<period-and-frequency>
Period is the total time for one on-off cycle to complete.

The frequency of a PWM signal is the number of cycles it completes in
one second, measured in Hertz (Hz). Frequency is the inverse of the
period. So, a higher frequency means a shorter period, resulting in
faster switching between HIGH and LOW states.

\\\[ = \\frac{1}{} \\\]

So if the period is 1 second, then the frequency will be 1HZ.

\\\[ 1 = \\frac{1 }{1 } = \\frac{1}{1 } \\\]

For example, if the period is 20ms(0.02s), the frequency will be 50Hz.

\\\[ = \\frac{1}{20 } = \\frac{1}{0.02 } = 50 \\\]

#strong[Calculating Cycle count from Frequency per second]

The Formula to calculate cycle count: \ \\\[ = \\times \\\]

If a PWM signal has a frequency of 50Hz, it means it completes 50 cycles
in one second.

In the next chapter, we will go in depth into the PWM and timer.
