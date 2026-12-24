<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-grain-modern.csd: Grain
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab5@global:i = ftgen(5, 0, 512, 20, 2)  // Hanning window
Tab10@global:i = ftgen(10, 0, 16384, 1, "beats.wav", 0, 0, 0)

instr 1

  nsnd:i = 10
  basfrq:i = 44100 / ftlen(nsnd)                      // Use original sample rate of insnd file

  amp:k = expseg:k(0.001, p3 / 2, 0.1, p3 / 2, 0.01)  // a swell in amplitude
  kpitch:k = line:k(basfrq, p3, basfrq * 0.8)
  dens:k = line:k(600, p3, 100)
  aoff:k = line:k(0, p3, 0.1)
  poff:k = line:k(0, p3, basfrq * 0.5)
  gdur:k = line:k(0.4, p3, 0.01)
  maxgdur:i = 0.5

  sigL:a = grain(amp, kpitch, dens, aoff, poff, gdur, nsnd, 5, maxgdur, 0.0)
  sigR:a = grain(amp, kpitch, dens, aoff, poff, gdur, nsnd, 5, maxgdur, 0.0)
  outs sigL, sigR

endin
</CsInstruments>
<CsScore>
i 1 0 15
e
</CsScore>
</CsoundSynthesizer>
