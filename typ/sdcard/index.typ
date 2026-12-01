{{\#title SD Card and MicroSD Card Basics for ESP32 and Embedded Rust}}

= SD Card (SDC/MMC)
<sd-card-sdcmmc>
Sooner or later, you might need to save data you collect from sensors,
game files, or other information. One of the perfect choices is to store
it on an SD card. In this section, we will learn how to use an SD card
module with the ESP32.

== MMC
<mmc>
The MultiMediaCard (MMC) was introduced as an early type of flash memory
storage, preceding the SD Card. It was commonly used in devices such as
camcorders, digital cameras, and portable music players. MMCs store data
as electrical charges in flash memory cells, unlike optical disks, which
rely on laser-encoded data on reflective surfaces.

== SD (Secure Digital) Card
<sd-secure-digital-card>
The Secure Digital Card (SDC), commonly referred to as an SD Card, is an
evolution of the MMC. SD Cards are widely used as external storage in
electronic devices such as cameras, smartphones. A smaller variant, the
microSD card, is commonly used in smartphones, drones, and other
devices.

Image credit: Based on SD card by Tkgd2007, licensed under the GFDL and
CC BY-SA 3.0, 2.5, 2.0, 1.0.
SD cards read and write data in blocks, typically 512 bytes in size,
allowing them to function as block devices; this makes SD cards behave
much like hard drives.

== Hardware Requirements
<hardware-requirements>
We'll be using the Micro SD Card adapter module. You can search for
either "Micro SD Card Reader Module" or "Micro SD Card Adapter" to find
them.

And of course, you'll need a microSD card. The SD card should be
formatted with FAT32; Depending on your computer's hardware, you might
need a separate SD card adapter (not the one mentioned above) to format
the microSD card. Some laptops comes with direct microSD card support.

== Protocol
<protocol>
To work with an SD card, we can use the SD Bus protocol, SPI protocol,
or UHS-II Bus protocol. The Raspberry Pi (but not the Raspberry Pi Pico)
uses the SD Bus protocol, which is more complicated than SPI. The full
details of the SD Bus protocol are not publicly available and can only
be accessed through the SD Association. In this guide, we will use the
SPI protocol because the Rust driver we are using is made to work with
it.

=== References:
<references>
- I highly recommend watching Jonathan Pallant's
  #link("https://www.youtube.com/watch?v=-ewuFNKIAVI")[talk] at Euro
  Rust 2024 on writing an SD card driver in Rust. He wrote the driver we
  are going to use (originally he created it to run MS-DOS on ARM). It
  is not intended for production systems.
- If you want to understand how it works under the hood in SPI mode, you
  can refer to this article:
  #link("http://elm-chan.org/docs/mmc/mmc_e.html")[How to Use MMC/SDC]
