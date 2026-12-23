<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2303-modern.csd: Wet and Dry
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

instr 2303                                   // noise burst, p4: how much of it is wet
  burst:a = randi:a(linseg:k(0.57, 0.1, 0.03, p3 - 0.1, 0), sr / 2, 0.5)
  send += burst * p4
  outall(burst * (1 - p4))
endin

instr 2304                                   // reverb
  outall(reverb(send, p4) + send)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2303  0     .2   0
i 2303  2     .2   .1
i 2303  4     .2   .25
i 2303  6     .2   .5
//ins   strt  dur  rt60
i 2304  0     1.5  1.3
i 2304  2     1.5  1.3
i 2304  4     1.5  1.3
i 2304  6     1.5  1.3
</CsScore>
</CsoundSynthesizer>
