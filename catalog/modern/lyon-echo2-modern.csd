<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-echo2-modern.csd: Two Filtered Echoes
// Eric Lyon. From The Csound Catalog: Lyon Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

glp1@global:i = 1 / 10
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
// f1 0 8192 10 1
// i1 0 dur echotime gain file skip
instr 1
  roll:i = 600
  igain:i = p5
  echo:i = p4
  sp1:i = 0.237
  sp2:i = 0.1892
  dev:i = 0.005
  base:i = dev * 2.0
  idk:i = 0.015

  clean:a = linseg:a(1, p3 - idk, 1, idk, 0)
  in1:a, in2:a soundin "beat1.aif", p7
  in1 = in1 * igain
  in2 = in2 * igain
  lop1:a = tone(in1, roll)
  lop2:a = tone(in2, roll)
  del1:a = delay(in1, echo)
  del2:a = delay(in2, echo)
  mix1:a = lop1 + del1
  mix2:a = lop2 + del2
  del1 = oscili:a(dev, sp1, 1)
  del2 = oscili:a(dev, sp2, 1)
  del1 = del1 + base
  del2 = del2 + base
  ddl1:a delayr 0.5
  tap1:a = deltapi(del1)
  delayw mix1
  ddl2:a delayr 0.5
  tap2:a = deltapi(del2)
  delayw mix2

  left:a = tap1 + mix1
  right:a = tap2 + mix2
  outs left * clean, right * clean
endin
</CsInstruments>
<CsScore>
i 1 0 2.0 0.131362 .5 1 0
</CsScore>
</CsoundSynthesizer>
