<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-scrape-modern.csd: Scrape
// Damián Keller and Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)

gaL@global:a init 0
gaR@global:a init 0

alwayson "verb"

// Damian Keller. June 1997. Modified by dB
// Scraping. Gaussian noise is shaped by a sine function.
instr 1999                                   // the end
  event_i "e", 0, 40
endin

instr 1

  amp:k = rnd(p4)                            // overall amplitude.
  dur:i = p3                                 // duration
  // control
  ramp:k = linseg:k(1, rnd(dur), 0)          // intensity.
  rate:k = linseg:k(rnd(18), dur, rnd(0.2))  // rate of scraping
  // source: gaussian noise.
  a1:a = gauss:a(rnd(ramp))
  // windowed with sine.
  a2:a = oscili:a(1, rate, 1)
  a3:a = a1 * a2 * amp
  kpan:k = lfo:k(1, rnd(12))
  aL:a, aR:a pan2 a3, kpan
  outs aL / 32768, aR / 32768

  gaL += aL * rnd(0.5)
  gaR += aR * rnd(0.5)
endin

instr verb
  denorm gaL, gaR
  arL:a, arR:a reverbsc gaL, gaR, 0.93, sr / 2
  outs arL / 32768, arR / 32768
  clear gaL, gaR
endin
</CsInstruments>
<CsScore>
i 1999 0 40  // stops after 40 seconds
// sine weights control spectral regions.
//  st dur amp
i 1 0  10  30000
i 1 3  1   0
</CsScore>
</CsoundSynthesizer>
