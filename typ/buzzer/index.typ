{{\#title Active vs Passive Buzzer Explained for ESP32 Projects}}

= Buzzer
<buzzer>
In this section, we will explore some fun activities using the `buzzer`.

- #strong[Active or Passive Buzzer]
- #strong[Jumper Wires]:

== Introduction to Buzzer
<introduction-to-buzzer>
A buzzer is an electronic device used to generate sound, beeps, or even
melodies, and is commonly found in alarm systems, timers, computers, and
for confirming user inputs, such as mouse clicks or keystrokes. Buzzers
serve as audio signaling devices, providing audible feedback for various
actions.

== Active Buzzer vs Passive Buzzer
<active-buzzer-vs-passive-buzzer>
=== Active Buzzer:
<active-buzzer>
- #strong[Built-in Oscillator]: An active buzzer has an internal
  oscillator that generates the tone automatically when power is
  applied. You can identify whether you have active buzzer or not by
  connecting the buzzer directly to the battery and it will make a
  sound.

- #strong[Simpler Usage]: No need to worry about generating specific
  frequencies since the buzzer does it internally.

- #strong[Tone]: Typically produces a single tone or a fixed frequency.

- #strong[How to identify]: Usually has a white covering on top and a
  black smooth finish at the bottom. It produces sound when connected
  directly to a battery.

=== Passive Buzzer:
<passive-buzzer>
- #strong[External Signal Required]: A passive buzzer requires an
  external signal to generate sound. It does not have an internal
  oscillator, so it relies on a microcontroller to provide a frequency.
- #strong[Flexible Tones]: You can control the frequency and create
  different tones, melodies, or alarms based on the input signal.

- #strong[How to identify]: Typically has no covering on the top and
  looks like a PCB-style blue or green covering at the bottom.

== Which one ?
<which-one>
=== Choose #strong[Active Buzzer] if:
<choose-active-buzzer-if>
- You need a simple, fixed tone or beep. It's ideal for basic alerts,
  alarms, or user input confirmation.

=== Choose #strong[Passive Buzzer] if:
<choose-passive-buzzer-if>
- You want to generate different tones, melodies, or sound patterns.
