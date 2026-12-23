<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2312-modern.csd: Parallel Allpass Filters
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

// two allpass filters and a delay that wanders
opcode early(in:a, time1:i, loop1:i, time2:i, loop2:i, speed:i, seed:i):(a, a)
  dense:a = alpass(alpass(in, time1, loop1), time2, loop2)
  line:a delayr 0.3
  late:a = deltapi(randi:a(0.01, speed, seed) + 0.1)
  delayw(dense)
  xout(dense, late + dense * 0.5)
endop

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2312                                   // two parallel allpass filters
  dense1:a, late1:a early send, 1.7, 0.1, 1.01, 0.07, 1, 0.666
  dense2:a, late2:a early send, 1.5, 0.2, 1.33, 0.05, 0.95, 0.777
  outch(1, dense1, 2, dense2)                // the late sound is used in 2314
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .4
//ins   strt  dur
i 2312  0     12
</CsScore>
</CsoundSynthesizer>
