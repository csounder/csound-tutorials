<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-expsega-modern.csd: Exponential Segments at Audio Rate
// Kevin Conder. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// by Kevin Conder, Menno Knevel 2021

instr 1

  env:a = expsega(0.01, 0.1, 1, 0.1, 0.01)  // Define a short percussive amplitude envelope
  a1:a = oscili:a(env, 440)
  outs a1 * 0.87, a1 * 0.87

endin
</CsInstruments>
<CsScore>
i 1 0 1
i 1 1 1
i 1 2 1
i 1 3 3
e
</CsScore>
</CsoundSynthesizer>
