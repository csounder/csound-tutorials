<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-ptrack-modern.csd: Follow the Pitch
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  hop:i = p4
  aout:a = diskin2:a("fox.wav", 1, 0, 1)
  kf:k, ka:k ptrack aout, hop  // pitch track with different hopsizes
  cps:k = port(kf, 0.01)       // smooth freq
  amp:k = port(ka, 0.01)       // smooth amp
  // drive an oscillator
  sig:a = poscil:a(ampdb(amp) * 0dbfs, cps, 1)
  outs sig, sig

endin
</CsInstruments>
<CsScore>
// simple sine wave

i 1 0  5 128
i 1 6  5 512
i 1 12 5 1024
e
</CsScore>
</CsoundSynthesizer>
