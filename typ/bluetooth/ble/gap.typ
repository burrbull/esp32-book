{{\#title ESP32 Bluetooth Low Energy GAP Communication Explained}}

= Generic Access Profile (GAP)
<generic-access-profile-gap>
GAP (Generic Access Profile) is a set of rules that control how
Bluetooth Low Energy (BLE) devices discover, connect, and communicate
with each other.

== BLE Communication Types
<ble-communication-types>
BLE supports two main ways to communicate: #strong[connected
communication] and #strong[broadcast communication].

#strong[Connected Communication :] Two devices form a direct connection,
allowing them to send and receive data both ways. For example, a
smartwatch connects to a phone and continuously shares data like heart
rate, notifications, and step count.

#strong[Broadcast Communication:] A device sends data to all nearby
devices without making a direct connection. For example, a Bluetooth
beacon in a store broadcasts promotional messages to all phones in
range.

== Device Roles
<device-roles>
Imagine these roles like in real-world human communication. Just as
people interact in different ways depending on their roles in a
conversation, Bluetooth Low Energy (BLE) devices have specific roles.

#strong[📢 Broadcaster (connection-less)]: Sends out information
(advertisements) but cannot be connected to. \ For example, a beacon in
a shopping mall continuously sends discount offers to nearby
smartphones. The phones can receive the offers but cannot connect to the
beacon.

#strong[📡 Observer (connection-less)]: Listens for Bluetooth
advertisements but cannot connect to other devices. \ For example, a
smartphone app scans for beacons to detect nearby stores but does not
connect to them.

#strong[📱 Central (connection-oriented)]: This device searches for
other devices, connects to them, or reads their advertisement data. It
usually has more processing power and resources. It can handle multiple
connections at the same time.

For example, a smartphone connects to a smartwatch, a fitness tracker,
and wireless earbuds simultaneously.

#strong[⌚ Peripheral (connection-oriented)]: This device broadcasts
advertisements and accepts connection requests from central devices. For
example, a fitness tracker advertises itself so a smartphone can find
and connect to it for syncing health data.

== BLE Peripheral Discovery Modes & Advertisement Flags
<ble-peripheral-discovery-modes-advertisement-flags>
A BLE peripheral can be in different discovery modes, affecting how it
is detected by central devices. These modes are set using advertisement
flags in the advertising packet.

=== Discovery Modes
<discovery-modes>
+ #strong[Non-Discoverable]
  - Default mode when no advertising is active or when a connection is
    established. \
  - Cannot be discovered or connected to.
+ #strong[Limited-Discoverable]
  - Discoverable #strong[for a limited time] to save power. \
  - If no connection is made, the device goes idle.
+ #strong[General-Discoverable]
  - Advertises #strong[indefinitely] until a connection is established.

=== Advertisement Flags
<advertisement-flags>
These flags indicate the discovery mode and BLE support level. They are
combined using bitwise OR (`|`):

#figure(
  align(center)[#table(
    columns: (6.98%, 37.21%, 55.81%),
    align: (auto,auto,auto,),
    table.header([Bit], [Flag (in
      #link("https://github.com/embassy-rs/trouble")[`TrouBLE`]
      crate)], [Description],),
    table.hline(),
    [0], [`AD_FLAG_LE_LIMITED_DISCOVERABLE`], [Limited discoverable mode
    (temporary advertising).],
    [1], [`LE_GENERAL_DISCOVERABLE`], [General discoverable mode
    (advertises indefinitely).],
    [2], [`BR_EDR_NOT_SUPPORTED`], [Set when the device #strong[does not
    support] (or dont want to) Bluetooth Classic (BR/EDR).],
    [3], [`SIMUL_LE_BR_CONTROLLER`], [Set if the device can use both
    Bluetooth Low Energy (LE) and Classic Bluetooth at the same time
    (Controller level).],
    [4], [`SIMUL_LE_BR_HOST`], [Set if the device can run both Bluetooth
    Low Energy (LE) and Classic Bluetooth at the same time (Host
    level).],
    [5-7], [Reserved], [Not used.],
  )]
  , kind: table
  )

Example Using Bleps crate:

```rust
create_advertising_data(&[
   // Flags
   AdStructure::Flags(LE_GENERAL_DISCOVERABLE | BR_EDR_NOT_SUPPORTED)
   // Other advertisement data
]).unwrap()
```

Example Using Trouble crate:

```rust
    let mut adv_data = [0; 31];
    let len = AdStructure::encode_slice(
        &[
            // Flags
            AdStructure::Flags(LE_GENERAL_DISCOVERABLE | BR_EDR_NOT_SUPPORTED),
            // Other advertisement data
        ],
        &mut adv_data[..],
    )
    .unwrap();
```

This configures the peripheral to advertise indefinitely
(LE\_GENERAL\_DISCOVERABLE) while indicating that it does not support
Bluetooth Classic (BR\_EDR\_NOT\_SUPPORTED).
