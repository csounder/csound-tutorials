<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-wgbrass-modern.csd: Brass
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// Initialize the global variables.

// Instrument #1.
instr 1
  amp:k = 0.7
  freq:k = p4
  tens:k = p5
  att:i = p6
  vibf:k = p7
  ifn:i = 1

  // Create an amplitude envelope for the vibrato.
  vamp:k = line:k(0, p3, 0.5)

  a1:a = wgbrass(amp, freq, tens, att, vibf, vamp, ifn)
  outall a1 * 0.59
endin
</CsInstruments>
<CsScore>
// Table #1, a sine wave.

//         freq   tens  att  vibf
i 1 0 4 440 0.4 0.1  6.137
i 1 4 4 440 0.4 0.01 0.137
i 1 8 4 880 0.4 0.1  6.137
e
</CsScore>
</CsoundSynthesizer>
