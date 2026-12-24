<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-04c01-modern.csd: Ring Modulation, from 2 to 100 Hz
// Alex Hofmann. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

// written by Alex Hofmann (Mar. 2011)

instr 1
  Raise:a = expseg:a(2, 20, 100)
  Sine1:a = poscil:a(0.3, Raise, 1)
  Sine2:a = poscil:a(0.3, 440, 1)
  outall (Sine1 * Sine2) * 9.4
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
