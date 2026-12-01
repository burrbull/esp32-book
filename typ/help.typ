{{\#title Troubleshooting ESP32 Embedded Rust Development}}

= Help & Troubleshooting
<help-troubleshooting>
If you face any bugs, errors, or other issues while working on the
exercises, here are a few ways to troubleshoot and resolve them.

== 1. Compare with Working Code
<compare-with-working-code>
Check the complete code examples or clone the reference project for
comparison. Carefully review your code and `Cargo.toml` dependency
versions. Look out for any syntax or logic errors. If a required feature
is not enabled or there is a feature mismatch, make sure to enable the
correct features as shown in the exercise.

If you find a version mismatch, either adjust your code(research and
find a solution; it's a great way for you to learn and understand things
better) to work with the newer version or update the dependencies to
match the versions used in the tutorial.

== 2. Search or Report GitHub Issues
<search-or-report-github-issues>
Visit the GitHub issues page to see if someone else has encountered the
same problem:
#link("https://github.com/ImplFerris/esp32-book/issues?q=is%3Aissue")

If not, you can raise a new issue and describe your problem clearly.

== 3. Ask the Community
<ask-the-community>
The Rust Embedded community is active in the Matrix Chat. The Matrix
chat is an open network for secure, decentralized communication.

Here are some useful Matrix channels related to topics covered in this
book:

- #strong[Embedded Devices Working Group] \
  #link("https://matrix.to/#/#rust-embedded:matrix.org")[`#rust-embedded:matrix.org`]
  \ General discussions around using Rust for embedded development.

- #strong[ESP32 Development] \
  #link("https://matrix.to/#/#esp-rs:matrix.org")[`#esp-rs:matrix.org`]
  \ Focused on Rust development for the ESP32 family of chips.

- #strong[Debugging with Probe-rs] \
  #link("https://matrix.to/#/#probe-rs:matrix.org")[`#probe-rs:matrix.org`]
  \ For support and discussion around the
  #link("https://probe.rs")[probe-rs] debugging toolkit.

- #strong[Embedded Graphics] \
  #link("https://matrix.to/#/#rust-embedded-graphics:matrix.org")[`#rust-embedded-graphics:matrix.org`]
  \ For working with
  #link("https://docs.rs/embedded-graphics")[`embedded-graphics`], a
  drawing library for embedded systems.

You can create a Matrix account and join these channels to get help from
experienced developers.

You can find more community chat rooms in the
#link("https://github.com/rust-embedded/awesome-embedded-rust?tab=readme-ov-file#community-chat-rooms")[Awesome Embedded Rust - Community Chat Rooms section].

== 4. Discord
<discord>
There is an unofficial Discord community for Embedded Rust where you can
ask questions, discuss topics, share your experiences, and showcase your
projects. It is especially useful for learners and general discussion.

Keep in mind that most HAL and embedded ecosystem maintainers are more
active on Matrix. Still, this Discord server can be a good place to
learn and interact with others.

Join here: #link("https://discord.gg/NHenanPUuG")
