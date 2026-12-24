<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-instrument-patch-modern.csd: A Reverb that Is Connected, Not Mixed
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

connect "1", "Outl", "reverby", "InL"
connect "1", "Outr", "reverby", "InR"

alwayson "reverby", 1
instr 1999  // the end
  event_i "e", 0, 5
endin

instr 1

  aIn:a = diskin2:a("fox.wav", 1)
  outleta "Outl", aIn
  outleta "Outr", aIn

endin

instr reverby

  InL:a = inleta("InL")
  InR:a = inleta("InR")

  al:a, ar:a reverbsc InL, InR, 0.7, 21000
  fxlev:i = 0.5
  al = (InL * fxlev) + (al * (1 - fxlev))
  ar = (InR * fxlev) + (ar * (1 - fxlev))
  outs al, ar

endin
</CsInstruments>
<CsScore>
i 1999 0 5  // stops after 5 seconds
i 1    0 3
</CsScore>
</CsoundSynthesizer>
