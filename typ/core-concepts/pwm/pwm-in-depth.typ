{{\#title Understanding PWM Timers and Duty Cycle in Embedded Systems}}

= PWM in Depth
<pwm-in-depth>
== Timer Operation
<timer-operation>
The timer plays a key role in the PWM generator. It counts from zero to
a specified maximum value (stored in a register), then resets and starts
the cycle over. This counting process determines the duration of one
complete cycle, called the period.

== Compare Value
<compare-value>
The timer's hardware compares its current count with a compare value
(stored in a register). When the count is less than the compare value,
the signal stays high; when the count exceeds the compare value, the
signal goes low.

== PWM Resolution
<pwm-resolution>
In PWM (Pulse Width Modulation), resolution refers to how precisely the
duty cycle can be controlled. This is determined by the number of bits
used in the PWM's compare register.

The timer counts from 0 to a maximum value based on the resolution. The
higher the resolution, the more finely the duty cycle can be adjusted.

For a system with #strong[n] bits of resolution, the timer can count
from 0 to \\(2^n - 1\\), which gives \\(2^n\\) possible levels for the
duty cycle.

For example: - 8-bit resolution allows the timer to count from 0 to 255,
providing 256 possible duty cycle levels. - 10-bit resolution allows the
timer to count from 0 to 1023, providing 1024 possible duty cycle
levels.

Higher resolution gives more precise control over the duty cycle but
also means the timer must count more values within the same period,
which could lower the frequency or require more processing power.
Essentially, the resolution defines how many distinct duty cycle values
can be set, with more bits offering finer adjustments.

== Simulation
<simulation>
You can modify the PWM resolution bits and duty cycle in this
simulation. Adjusting the PWM resolution bits increases the maximum
count but remains within the time period (it does not affect the duty
cycle). Changing the duty cycle adjusts the on and off states
accordingly, but it also stays within the period.

#block[
```
<div class="control">
  <label for="resolution">PWM Resolution (Bits): </label>
  <input type="range" id="resolution" min="4" max="20" value="8">
  <input type="number" id="resolutionNumber" min="4" max="20" value="8">
</div>
<div class="control">
  <label for="dutyCycle">Duty Cycle (%): </label>
  <input type="range" id="dutyCycle" min="0" max="100" value="75">
  <input type="number" id="dutyCycleNumber" min="0" max="100" value="75">
</div>
```

]
#block[
```
<canvas id="timerCanvas" width="800" height="200"></canvas>
<canvas id="pwmCanvas" width="800" height="150"></canvas>
```

] <simulation-div>
== Relationship Between Duty Cycle, Frequency, and Resolution
<relationship-between-duty-cycle-frequency-and-resolution>
This diagram illustrates the relationship between duty cycle, frequency,
period, pulse width, and resolution. While it may seem a bit complex at
first glance, breaking it down helps to clarify these concepts.

In this example, the timer resolution is 4 bits, meaning the timer
counts from 0 to 15. When the timer reaches its maximum value, an
overflow interrupt is triggered (indicated by the blue arrow), and the
counter resets to 0. The time it takes for the timer to count from 0 to
its maximum value is called as "period".

The duty cycle is configured to 50%, meaning the signal remains high for
half the period. At each step in the counting process, the timer
compares its current count with the duty cycle's compare value. When the
timer count exceeds this compare value (marked by the yellow arrow), the
signal transitions from high to low. This triggers the compare
interrupt, signaling the state change.

The time during which the signal is high is referred to as the pulse
width.
