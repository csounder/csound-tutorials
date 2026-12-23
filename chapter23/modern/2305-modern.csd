<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2305-modern.csd: A Stereo Reverb
// Eric Lyon. From The Csound Book, chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

send@global:a = init(0)                      // the effects send

// twelve echoes, six for each side
opcode scatter(in:a):(a, a)
  line:a delayr 0.2
  left:a = deltap(0.0430) + deltap(0.0320) + deltap(0.1458) + deltap(0.1423) + deltap(0.0103) + deltap(0.0239)
  right:a = deltap(0.0446) + deltap(0.1035) + deltap(0.1067) + deltap(0.0087) + deltap(0.0837) + deltap(0.1676)
  delayw(in)
  xout(left, right)
endop

instr 2303                                   // noise burst, p4: how much of it is wet
  burst:a = randi:a(linseg:k(0.57, 0.1, 0.03, p3 - 0.1, 0), sr / 2, 0.5)
  send += burst * p4
  outall(burst * (1 - p4))
endin

instr 2305                                   // stereo diffusion of echoes
  left:a, right:a scatter send
  left = reverb(left, p4)
  right = reverb(right, p4)
  outch(1, left / 6, 2, right / 6)
  send = 0
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  wet
i 2303  0     .2   .6
i 2303  2     .2   .5
i 2303  4     .2   .4
i 2303  6     .2   .3
//ins   strt  dur  rt60
i 2305  0     10   2.2
</CsScore>
</CsoundSynthesizer>
