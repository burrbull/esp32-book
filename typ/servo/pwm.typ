{{\#title Learn How PWM Controls Servo Motor Position | ESP32 Rust
Book}}

= Changing Servo motor's Position based on PWM Duty Cycle
<changing-servo-motors-position-based-on-pwm-duty-cycle>
The servo motor we're using operates at a 50Hz frequency, which means
that a pulse is sent every 20 milliseconds (ms).

Let's break this down further: - #strong[50Hz Frequency:] Frequency
refers to how many times an event happens in a given time period. A 50Hz
frequency means that the servo expects a pulse to occur 50 times per
second. In other words, the servo receives a pulse every 1/50th of a
second, which is 20 milliseconds. - #strong[20ms Time Interval:] This
20ms is the time between each pulse. It means that every 20
milliseconds, the servo expects a new pulse to adjust its position.
Within this 20ms period, the width of the pulse (how long it stays
"high") determines the angle at which the servo will move.

So, when we say the servo operates at 50Hz, it means that the motor is
constantly receiving pulses every 20ms to keep it in motion or adjust
its position based on the width of each pulse.

== Pulse Width and Duty Cycle
<pulse-width-and-duty-cycle>
Let's dive deeper into how different pulse widths like 0.5ms, 1.5ms, and
2.5ms affect the servo's position.

=== #strong[0.5ms Pulse (Position: 0 degrees)]
<ms-pulse-position-0-degrees>
- #strong[What Happens]: A 0.5ms pulse means the signal is "high" for
  0.5 milliseconds within each 20ms cycle. The servo interprets this as
  a command to move to the 0-degree position.

- #strong[Duty Cycle]: The duty cycle refers to the percentage of time
  the signal is "high" in one complete cycle. For a 0.5ms pulse: \\\[ =
  \\frac{0.5 }{20 } \\times 100 = 2.5\\% \\\]

  This means that for just 2.5% of each 20ms cycle, the signal stays
  "high" causing the servo to rotate to the 0-degree position.

=== #strong[1.5ms Pulse (Position: 90 degrees)]
<ms-pulse-position-90-degrees>
- #strong[What Happens]: A 1.5ms pulse means the signal is "high" for
  1.5 milliseconds in the 20ms cycle. The servo moves to its neutral
  position, around 90 degrees (middle position).
- #strong[Duty Cycle]: For a 1.5ms pulse: \\\[ = \\frac{1.5 }{20 }
  \\times 100 = 7.5\\% \\\] Here, the signal stays "high" for 7.5% of
  the cycle, which positions the servo at 90 degrees (neutral).

=== #strong[2.5ms Pulse (Position: 180 degrees)]
<ms-pulse-position-180-degrees>
- #strong[What Happens]: A 2.5ms pulse means the signal is "high" for
  2.5 milliseconds in the 20ms cycle. The servo will move to its maximum
  position, typically 180 degrees (full rotation to one side).
- #strong[Duty Cycle]: For a 2.5ms pulse: \\\[ = \\frac{2.5 }{20 }
  \\times 100 = 12.5\\% \\\] In this case, the signal is "high" for
  12.5% of the cycle, which causes the servo to rotate to 180 degrees.
