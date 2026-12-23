<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// lyon-echo1-modern.csd: Mono to Stereo Echo Reverb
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
  in1:a = soundin(p6, p7)
  in1 = in1 * igain
  lop:a = tone(in1, roll)
  del:a = delay(in1, echo)
  mix:a = lop + del
  del1:a = oscili:a(dev, sp1, 1)
  del2:a = oscili:a(dev, sp2, 1)
  del1 = del1 + base
  del2 = del2 + base
  ddl1:a delayr 0.5
  tap1:a = deltapi(del1)
  tap2:a = deltapi(del2)
  delayw mix
  mid:a = mix * 0.7
  left:a = tap1 + mid
  right:a = tap2 + mid
  outs left * clean, right * clean
endin
</CsInstruments>
<CsScore>
// mono -> stereo reverb with feedback echo

// dur echotime gain file skip

i 1 0 7 .2 1.0 5 0
s
i 1 0 7 .5 1.0 5 0
s
i 1 0 7 1 1.0 5 0
s
i 1 0 7 2 1.0 5 0
s
i 1 0 7 .05 1.0 5 0
s
i 1 0 7 .005 1.0 5 0
</CsScore>
</CsoundSynthesizer>
