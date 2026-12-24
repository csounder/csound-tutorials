<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-balance-modern.csd: Balance
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1
  // Generate a band-limited pulse train.
  src:a = buzz(0.9, 440, sr / 440, 1)

  // Send the source signal through 2 filters.
  a1:a = reson(src, 1000, 100)
  a2:a = reson(a1, 3000, 500)

  // Balance the filtered signal with the source.
  fin:a = balance(a2, src)
  outs fin * 3.9, fin * 3.9

endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
