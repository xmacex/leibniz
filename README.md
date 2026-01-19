# Leibniz

Binary subsystem for crow, with strong inspiration from the Xaoc [Leibniz Binary Subsystem](https://xaocdevices.com/main/drezno/). The idea is to digitise the crow input(s) into their binary represeantations, and mess around with binary operations.

## leibniz.lua

Output digitised inputs and their binary AND and OR.

    → 1 signal 1
    → 2 signal 2
      1 digital 1  →
      2 digital 2  →
      3 AND        →
      4 OR         →

## leibniz-bittaps.lua

    → 1 signal
    → 2 sample
      1 bit 1  →
      2 bit 2  →
      3 bit 3  →
      4 bit 4  →

Also plays jf. Options for jf is to mirror the first 4 bit nibble, to output the full second 4 bit nibble on 2N-6N, or use the righthand side of jf to output what overflows crow (e.g. with bitdepth 5 use 6N for the last bit, and with bitdepth 7, use 4N-6N for the last three).

## leibniz-bittaps-jf.lua

Same as above, but with jf disabled by default.

Respect for the innovative idea Xaoc!
