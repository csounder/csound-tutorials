<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-taninv2-modern.csd: The Arctangent of Two Sounds
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1

  a1:a = oscili:a(0.1, p4)
  a2:a = oscili:a(0.1, p5)
  shape:a = taninv2:a(a1, a2)
  declick:k = linseg:k(0, 0.3, 0.2, p3 - 0.6, 0.2, 0.3, 0)
  outs shape * declick, shape * declick
endin

instr 2

  a1:a = diskin:a(p4, 1)
  a2:a = a1
  shape:a = taninv2:a(a1, a2)
  declick:k = linseg:k(0, 0.3, 0.2, p3 - 0.6, 0.2, 0.3, 0)
  outs shape * declick * 0.5, shape * declick * 0.5
endin
</CsInstruments>
<CsScore>
i 1 0  3 440       300
i 1 3  3 200       210
i 1 6  3 50        40
i 1 9  3 50        3000
i 2 12 3 "fox.wav"
</CsScore>
</CsoundSynthesizer>
