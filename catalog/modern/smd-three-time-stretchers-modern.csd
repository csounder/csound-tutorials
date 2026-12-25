<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// smd-three-time-stretchers-modern.csd: Half Speed, Three Ways
// Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Modern (Csound 7) style.
// From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gifn@global:i = ftgen(0, 0, 0, 1, "fox.wav", 0, 0, 1)

instr 1
  spd:k = p4
  scl:k = 1.5 / spd
  a1:a = diskin:a("fox.wav", spd)
  fs1:f = pvsanal(a1, 4096, 512, 4096, 1)
  outall (pvsynth(pvscale(fs1, scl)) * 0.8) * 0.68
endin

instr 2
  a1:a = temposcal:a(p4, 1, 1.5, gifn, 1)
  outall (a1 * 0.8) * 0.68
endin

instr 3
  fs1:f = pvstanal(p4, 1, p5, gifn)
  fs2:f = pvswarp(fs1, 1 / p5, 0)
  outall (pvsynth(fs2)) * 0.68

endin
</CsInstruments>
<CsScore>
i 1 0   5.5 .5  // slower playback, and the pitch is set right again
i 2 5.5 5.5 .5  // temposcal
i 3 11  5.5 .5 1.5  // pvstanal, the formants stay
e
</CsScore>
</CsoundSynthesizer>
