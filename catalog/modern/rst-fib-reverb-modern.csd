<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-reverb-modern.csd: Fibonacci Reverb
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Reverb
// made for this library by Dr.B & Dr.C, December 2026
// Four delay lines feed each other. Their lengths are the Fibonacci numbers 987, 1597, 2584 and 4181 samples.
// Two neighbors in this row never have a common divisor, so the echoes hardly ever fall on each other.

seed 0
gVoice@global:i = ftgen(0, 0, 0, 1, "hamlet.aif", 0, 0, 1)
gDrums@global:i = ftgen(0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1)
gSax@global:i = ftgen(0, 0, 0, 1, "altosax.aif", 0, 0, 1)

opcode Source(which:i):a  // a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
  if which < 4 then
  itab:i = (which == 1 ? gDrums : (which == 2 ? gVoice : gSax))
  aph:a = phasor:a(sr / ftlen(itab))
  sig:a = table3:a(aph, itab, 1)
  sig = sig * 0.8
  else
  noi:a = rand:a(0.8, 2)
  trg:a = mpulse(1, 2)
  sig = tone(trg * 20 * noi, 4000)
  sig = tanh:a(sig)
  endif
  xout sig
endop

instr 1
  size:k init 1           // Size of the room, .1 to 3
  back:k init 0.88        // How long it rings, .3 to .97
  dark:k init 6000        // Brightness, 500 to 14000
  move:k init 0.3         // The walls move, 0 to 1
  mix:k init 0.5          // Room, 0 to 1
  dry:a = Source(p4)
  ksz:k = port(size, 0.2, i(size))
  km1:k = poscil:k(move * 0.0004, 0.55)
  km2:k = poscil:k(move * 0.0004, 0.89)
  km3:k = poscil:k(move * 0.0004, 1.44)
  km4:k = poscil:k(move * 0.0004, 2.33)
  aw1:a init 0
  aw2:a init 0
  aw3:a init 0
  aw4:a init 0
  asum:a = (aw1 + aw2 + aw3 + aw4) * 0.5 // every wall gets back what all of them send, without its own
  ain:a = dry * 0.5
  ab1:a delayr 0.4
  a1:a = deltap3(987 / sr * ksz + km1 + 0.001)
  delayw ain + (asum - aw1) * back
  ab2:a delayr 0.4
  a2:a = deltap3(1597 / sr * ksz + km2 + 0.001)
  delayw ain + (asum - aw2) * back
  ab3:a delayr 0.4
  a3:a = deltap3(2584 / sr * ksz + km3 + 0.001)
  delayw ain + (asum - aw3) * back
  ab4:a delayr 0.4
  a4:a = deltap3(4181 / sr * ksz + km4 + 0.001)
  delayw ain + (asum - aw4) * back
  aw1 = tone(a1, dark)
  aw2 = tone(a2, dark)
  aw3 = tone(a3, dark)
  aw4 = tone(a4, dark)
  env:a = linsegr:a(1, 1, 1, 1.5, 0)
  outs (dry * (1 - mix) + tanh(a1 + a3) * mix) * env, (dry * (1 - mix) + tanh(a2 + a4) * mix) * env
endin
</CsInstruments>
<CsScore>
i 1 0  5 4
i 1 5  8 3
i 1 13 8 2
e
</CsScore>
</CsoundSynthesizer>
