<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fof-stretch-modern.csd: Stretch a Sound with fof
// Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)
Tab7@global:i = ftgen(7, 0, 8192, 19, .5, 1, 270, 1)
Tab10@global:i = ftgen(10, 0, 131072, 1, "hellorcb.aif", 0, 0, 1)

instr 1

  nsnd:i = 10
  bas:i = sr / ftlen(nsnd)
  fund:k = 38
  form:k = bas

  kphs:k = line:k(0, p3, 1)
  gliss:k = line:k(0, p3, 0.5)

  dur:k = 2.5 / fund
  ris:k = dur / 2.1
  dec:k = ris
  olaps:i = 20
  a1:a = fof2(0.702, fund, form, 0, 0, ris, dur, dec, olaps, nsnd, 7, p3, kphs, gliss)
  outall a1

endin
</CsInstruments>
<CsScore>
i 1 0 12
// f7 0 8192 7 0 8192 1
// f10 0 131072 1 "hellorcb.aif" 0 0 1

// i1 0 8
</CsScore>
</CsoundSynthesizer>
