<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-plltrack-modern.csd: Follow the Pitch with a Locked Loop
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 65536, 10, 1)  // sine wave

instr 1

  kd:k = p4
  a1:a = diskin2:a("fox.wav", 1, 0, 1)
  apitch:a, loc:a plltrack a1, kd
  krms:k = rms(a1)
  krms = port(krms, 0.01)
  sig:a = buzz(krms, apitch, 10, 1)
  outs sig * 2.9, sig * 2.9  // mix in some dry signal as well

endin
</CsInstruments>
<CsScore>
i 1 0 6 0.1
i 1 7 6 0.3  // more feedback

e
</CsScore>
</CsoundSynthesizer>
