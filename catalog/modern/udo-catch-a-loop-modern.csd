<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// udo-catch-a-loop-modern.csd: Catch It and Turn It Around
// Victor Lazzarini. From The Csound Catalog: User-Defined Opcodes. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gTape@global:i = ftgen(0, 0, 65536, 2, 0)
opcode SigRec(ain:a, pit:k, ktr:k, ifn:i, len:i, ic:i):a
  setksmps 1
  ap:a init 0
  kp:k init 0
  cft:i = ic * sr
  end:i = len * sr
  cft1:i = cft + end
  kt:k = trigger(ktr, 1, 0)
  if kt > 0 then
  trig:k = 1
  kp = 0
  endif
  if trig > 0 then
  ap = kp
  if kp < end then
  tablew ain, ap, ifn
  endif
  if kp >= end then
  if kp < cft1 then
  kfd:k = (kp - end) / cft
  aout:a = table:a(ap - end, ifn)
  aout = aout * kfd
  tablew ain * (1 - kfd) + aout, ap - end, ifn
  else
  trig = 0
  endif
  endif
  kp = kp + 1
  endif
  if trig == 0 then
  aout = table:a(kp, ifn)
  kp = kp + pit
  if kp > end then
  kp = kp - end
  elseif kp < 0 then
  kp = end - 1
  endif
  endif
  xout aout
endop

instr 1
  Every:k init 0.5                               // New recordings in a second, 0.1 to 4
  kPitch:k init -1                               // Speed of the loop, -2 to 2
  Mix:k init 0.8                                 // Mix, 0 to 1
  ain:a = diskin2:a("808loopMono.wav", 1, 0, 1)  // the live input
  trig:k = metro(Every)
  loop:a = SigRec(ain, kPitch, trig, gTape, 0.4, 0.02)
  aout:a = ain * (1 - Mix) + loop * Mix
  outs aout, aout
endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
