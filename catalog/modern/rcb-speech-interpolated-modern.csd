<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rcb-speech-interpolated-modern.csd: A Voice between Two Copies of Itself
// Unknown author. From The Csound Catalog: Processing Studies. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1
  amp1:i = p4
  amp2:i = p5
  ifmod:i = p6
  frq:i = p7
  frq2:i = p8
  k1:k = line:k(0, p3, 1.4)
  k2:k = line:k(0, p3, 1)
  pvbufread k1, "hamlet.pvc"
  a1:a = pvinterp(k1, ifmod, "hamlet.pvc", frq, frq2, amp1, amp2, k2, k2)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// i st dur amp1 amp2 fmod frq1 frq2

i 1 0 5 1 1 1 1 1

i 1 5 2.5 1 1 .8 2 .7

i 1 7.5 8 1 1 2 .4 2

i 1 15.5 8 .8 .8 0.2 .4 2

i 1 23.5 6 1 1 1 1 .5

i 1 29.6 2 1 1 1 1 1

e
</CsScore>
</CsoundSynthesizer>
