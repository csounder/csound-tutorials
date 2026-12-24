<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-king5-modern.csd: Four Buzzes in a Chorus
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 10, 5, 7, 4, 5, 3, 4, 2, 4, 1, 4)
Tab2@global:i = ftgen(2, 0, 8192, 10, 1, 9, 1, 7, 1, 5, 1, 3, 1, 1)

instr 1
  amp1:k = line:k(ampdbfs(p5), p3, 0)
  amp2:k = line:k(0, p3, ampdbfs(p5))
  s1a:a = oscil:a(20, cpspch(p4), 1)
  s1b:a = oscil:a(20, cpspch(p4) * 1.4987, 2)
  s1c:a = delay(s1b, 0.02)
  as1:a = s1a + s1c
  at1:a = atone(as1, cpspch(p4))
  s2a:a = oscil:a(20, cpspch(p4) * 1.4987, 2)
  s2b:a = oscil:a(20, cpspch(p4), 1)
  s2c:a = delay(s2a, 0.025)
  as2:a = s2a + s2c
  at2:a = atone(as2, cpspch(p4))
  b1a:a = gbuzz(20, at1, 5, 0, 1, 1)
  b1b:a = gbuzz(20, at1, 5, 0, 1, 2)
  ab1:a = delay(b1b, 0.015)
  port1:a = tone(ab1, 100)
  b2a:a = gbuzz(20, at1, 5, 0, 1, 1)
  b2b:a = gbuzz(20, at2, 5, 0, 2, 2)
  ab2:a = delay(b2b, 0.03)
  port2:a = tone(ab2, 100)
  ag1:a = gain(port1, amp2)
  ag2:a = gain(port2, amp1)
  add:a = oscil:a(20, 1 / cpspch(p4), 1)
  ddp:a = add + 50
  av1:a = vdelay(ag1, ddp, 100)
  av2:a = vdelay(ag2, ddp, 200)
  suml:a = ag1 + av1
  sumr:a = ag2 + av2
  outs suml, sumr
endin
</CsInstruments>
<CsScore>
t 0 150
i 1 0   3 7.02 -45
i 1 .5  4 7.06 -46
i 1 .6  5 6.09 -47
i 1 .75 6 6.06 -48
i 1 2   . 8.02 -48
i 1 2.5 . 5.06 -44
i 1 0   3 6.09 -49
i 1 4   4 7.01 -48
i 1 6   6 7.02 -45
</CsScore>
</CsoundSynthesizer>
