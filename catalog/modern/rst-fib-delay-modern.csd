<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-delay-modern.csd: Fibonacci Delay
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Fibonacci Delay
// made for this library by Dr.B & Dr.C, December 2026
// Seven echoes after 1, 2, 3, 5, 8, 13 and 21 units. They begin close together and spread out,
// as a ball does when you throw it up, and not as it does when it falls.

seed 0
gVoice@global:i = ftgen(0, 0, 0, 1, "hamlet.aif", 0, 0, 1)
gDrums@global:i = ftgen(0, 0, 0, 1, "drumsMlp.wav", 0, 0, 1)
gSax@global:i = ftgen(0, 0, 0, 1, "altosax.aif", 0, 0, 1)

opcode Source(which:i):a                      // a sound for the effect: 1 drums, 2 voice, 3 saxophone, 4 clicks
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

opcode Taps(ain:a, unit:k, loss:k, dark:k, ia:i, ib:i):(a, a) // one echo, and then the next one
  time:k = port(limit(ib * unit, 0.001, 3.9), 0.08, 0.1)
  echo:a = vdelay3(ain, a(time * 1000), 4000)
  lev:k = pow(loss, log(ib) / log(1.618034))  // each one softer by the same step
  echo = tone(echo, 12000 * pow(dark, log(ib)))
  aL:a, aR:a pan2 echo * lev, 0.5 + 0.45 * sin(ib * 2.4)
  if ib < 21 then
  aL2:a, aR2:a Taps ain, unit, loss, dark, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  unit:k init 0.1                             // One unit in seconds, .005 to .18
  loss:k init 0.8                             // How much is left from echo to echo, .4 to 1
  dark:k init 0.8                             // Each echo darker, .4 to 1
  kback:k init 0.25                           // Feedback, 0 to .6
  mix:k init 0.6                              // Echoes, 0 to 1
  dry:a = Source(p4)
  aback:a init 0
  aL:a, aR:a Taps dry + aback * kback, unit, loss, dark, 1, 1
  asum:a = (aL + aR) * 0.35
  aback = tanh:a(asum)
  env:a = linsegr:a(1, 1, 1, 0.5, 0)
  outs (dry * 0.7 + aL * mix) * env, (dry * 0.7 + aR * mix) * env
endin
</CsInstruments>
<CsScore>
i 1 0  6 4
i 1 6  8 2
i 1 14 7 1
e
</CsScore>
</CsoundSynthesizer>
