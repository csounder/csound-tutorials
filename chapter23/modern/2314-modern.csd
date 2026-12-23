<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2314-modern.csd: The Complete Stereo Reverb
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

// a mono wash of reverb: three combs side by side, an allpass and a lowpass
opcode wash(in:a):(a)
  combs:a = comb(in, 3.3, 1 / 10) + comb(in, 3.3, 1 / 23) + comb(in, 3.3, 1 / 41)
  xout(tone(alpass(combs, 2.6, 0.085), 3000))
endop

// a second wandering delay
opcode wander(in:a, seed:i):(a)
  line:a delayr 0.2
  moved:a = deltapi(randi:a(0.003, 1, seed) + 0.05)
  delayw(in)
  xout(moved)
endop

instr 2307                                   // speech, p4: how much of it is wet
  voice:a = soundin("speech1.aiff")
  send += voice * p4
  outall(voice * (1 - p4))
endin

instr 2314                                   // the complete stereo reverb
  dense1:a, late1:a early send, 1.7, 0.1, 1.01, 0.07, 1, 0.666
  dense2:a, late2:a early send, 1.5, 0.2, 1.33, 0.05, 0.95, 0.777
  mono:a = wash((late1 + late2) * 0.05)
  outch(1, wander(mono, 0.888) + late1, 2, wander(mono, 0.999) + late2)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2307  0     8    .4
//ins   strt  dur
i 2314  0     12
</CsScore>
</CsoundSynthesizer>
