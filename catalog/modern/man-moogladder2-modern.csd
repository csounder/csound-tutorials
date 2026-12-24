<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-moogladder2-modern.csd: Moog Ladder, Quicker Version
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  kfe:k = expseg:k(500, p3 * 0.9, 1800, p3 * 0.1, 3000)
  sig:a = buzz(1, 100, 20, 1)
  res:k = line:k(0.1, p3, 0.99)  // increase resonance
  fil:a = moogladder2(sig, kfe, res)
  outs fil, fil

endin
</CsInstruments>
<CsScore>
i 1 0 10
e
</CsScore>
</CsoundSynthesizer>
