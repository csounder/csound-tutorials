<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-gain-modern.csd: Gain
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  src:a = buzz(0.8, 440, sr / 440, 1)  // band-limited pulse train.
  a1:a = reson(src, 1000, 100)         // Sent through
  a2:a = reson(a1, 3000, 500)          // 2 filters
  krms:k = rms(src)                    // then balanced
  fin:a = gain(a2, krms)               // with source
  outs fin * 4.4, fin * 4.4
endin
</CsInstruments>
<CsScore>
// sine wave.

i 1 0 2
e
</CsScore>
</CsoundSynthesizer>
