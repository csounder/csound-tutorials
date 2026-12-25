<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-reverse-live-modern.csd: Backward in Real Time
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gi1@global:i = ftgen(1, 0, 32768, 7, 0, 32768, 0)
gi2@global:i = ftgen(2, 0, 32768, 9, 0.5, 1, 0)

opcode SigReverse(sig:a, kfd:k, ifn:i, win:i):a

  setksmps 1

  kwp:k init 0
  awp:a = kwp

  len:i = ftlen(ifn)                         // size of delay
  tablew sig, awp, ifn                       // delay writing
  as1:a = table:a(-kwp, ifn, 0, 0, 1)        // reverse tap 1
  as2:a = table:a(-kwp, ifn, 0, len / 2, 1)  // reverse tap 2
  env:k = table:k(kwp * 2, win, 0, 0, 1)     // crossfade envelope
  mix:a = as1 * env + as2 * (env - 1) * kfd  // mix
  kwp = kwp + 1

  if kwp > len then
  kwp = 0
  endif
  xout mix

endop

instr 1
  // asig1, asig2  ins
  sig:a = soundin("808loopMono.wav")
  sig2:a = soundin("808loopMono.wav")
  aout:a = SigReverse(sig, 1, 1, 2)
  outs aout * 0.85, sig2 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
