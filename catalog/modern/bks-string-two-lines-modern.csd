<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bks-string-two-lines-modern.csd: A String from Two Delay Lines
// Victor Lazzarini and others. From The Csound Catalog: Books: Zucco and Lazzarini. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

opcode String(amp:k, fun:i, pos:i, ipk:i):a
  setksmps 1
  in1:a init 0
  in2:a init 0
  del:i = 1 / (2 * fun)
  cnt:k = line:k(0, p3, p3)
  if cnt < del then
  init1:a = linseg:a(0, del * pos, 1, del * (1 - pos), 0)
  init2:a = linseg:a(0, del * (1 - pos), -1, del * pos, 0)
  else
  init1 = 0
  init2 = 0
  endif
  wg1:a delayr del
  pick1:a = deltap(del * (1 - ipk))
  delayw in1 + init1
  wg2:a delayr del
  pick2:a = deltap(del * ipk)
  delayw in2 + init2
  in1 = (-wg2 + delay1(-wg2)) * 0.5
  in2 = -wg1
  xout pick1 + pick2 * amp
endop

instr 1
  sig:a = String(p4, p5, 0.3, 0.05)
  outall sig / 11703
endin
</CsInstruments>
<CsScore>
i 1 0 1 10000 220
i 1 + 1 10000 440
i 1 + 1 10000 330
i 1 + 1 10000 275
i 1 + 1 10000 220
</CsScore>
</CsoundSynthesizer>
