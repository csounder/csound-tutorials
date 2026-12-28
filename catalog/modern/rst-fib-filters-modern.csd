<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-filters-modern.csd: Golden Resonances
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Golden Resonances
// made for this library by Dr.B & Dr.C, December 2026
// Eight resonances on 1, 2, 3, 5, 8, 13, 21 and 34 times a pitch that you choose.
// A drum or a voice begins to sing, and it keeps its own rhythm.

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

opcode Rings(ain:a, cps:k, dec:k, tilt:k, ia:i, ib:i):(a, a)
  kfr:k = cps * ib
  kok:k = (kfr < 14000 ? 1 : 0)
  kfr = limit:k(kfr, 20, 14000)
  aout:a = mvmfilter(ain, kfr, dec / sqrt(ib))
  aout = aout * kok * pow(ib, -tilt) / sqrt(1 + dec * 3000)
  aL:a, aR:a pan2 aout, 0.5 + 0.4 * sin(ib * 2.4)
  if ib < 34 then
  aL2:a, aR2:a Rings ain, cps, dec, tilt, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p5              // Pitch
  dec:k init 0.3          // How long they ring, .01 to 4
  tilt:k init 0.2         // Dark, 0 to 1.5
  walk:k init 0.2         // The pitch walks, 0 to 1
  mix:k init 0.8          // Resonances, 0 to 1
  dry:a = Source(p4)
  klfo:k = poscil:k(walk * 5, 0.21)
  aL:a, aR:a Rings dry, cps * semitone(int(klfo)), dec, tilt, 1, 1
  aL = tanh:a(aL * 3)
  aR = tanh:a(aR * 3)
  env:a = linsegr:a(1, 1, 1, 0.8, 0)
  outs ((dry * (1 - mix) + aL * mix * 0.7) * env) * 0.7, ((dry * (1 - mix) + aR * mix * 0.7) * env) * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0  7 1 110
i 1 7  8 2 146.83
i 1 15 6 3 73.42
e
</CsScore>
</CsoundSynthesizer>
