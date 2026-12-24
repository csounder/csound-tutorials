<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-scrape-modern.csd: Scraping the Floor
// Damián Keller. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 513, 10, 1)

// orchestra ; Scrape.orc
// Damian Keller. June 1997.
// Scraping floors. Gaussian noise is shaped by a sine function.

instr 1
  amp:k = p4                      // overall amplitude.
  dur:i = p3                      // duration
  // control
  ramp:k = linseg:k(1, dur, 0)    // intensity.
  rate:k = linseg:k(2, dur, 0.2)  // rate of scraping

  // source: gaussian noise.
  a1:a = gauss:a(ramp)

  // windowed with sine.
  a2:a = oscili:a(1, rate, 1)
  a3:a = a1 * a2 * amp
  outall a3
endin
</CsInstruments>
<CsScore>
// score
// Scrape.sco

// sine weights control spectral regions.

//  st dur amp
i 1 0  10  .916
</CsScore>
</CsoundSynthesizer>
