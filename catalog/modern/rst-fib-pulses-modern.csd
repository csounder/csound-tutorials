<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-fib-pulses-modern.csd: Golden Gate
// Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Golden Gate
// made for this library by Dr.B & Dr.C, December 2026
// Five gates cut one sound: 2, 3, 5, 8 and 13 times in each round. Each gate works on another part of the spectrum.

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

opcode Gates(ain:a, kround:k, deep:k, open:k, ia:i, ib:i):(a, a)
  aph:a = phasor:a(kround * ib)
  kph:k = downsamp(aph)
  gate:k = (kph < open ? 1 : 0)
  gate = port(gate, 0.004)
  low:i = 90 * pow(2.4, log(ib) / log(1.618034) - 1) // low bands have few pulses, high ones many
  band:a = butterbp(ain, low * 1.5, low * 1.4)
  band = band * a(1 - deep + deep * gate)
  aL:a, aR:a pan2 band, 0.5 + 0.35 * sin(ib * 2.4)
  if ib < 13 then
  aL2:a, aR2:a Gates ain, kround, deep, open, ib, ia + ib
  aL += aL2
  aR += aR2
  endif
  xout aL, aR
endop

instr 1
  cps:i = p4              // Pitch
  amp:i = p5              // Loudness
  kround:k init 0.5       // Rounds in a second, .05 to 4
  deep:k init 1           // Depth of the gates, 0 to 1
  open:k init 0.382       // How long they stay open, .05 to .9
  det:k init 0.3          // Thickness, 0 to 1
  a1:a = vco2(0.35, cps)
  a2:a = vco2(0.35, cps * (1 + det * 0.012))
  a3:a = vco2(0.35, cps * (1.5 - det * 0.009))
  a4:a = vco2(0.35, cps * 0.5)
  aL:a, aR:a Gates a1 + a2 + a3 + a4, kround, deep, open, 1, 2
  env:a = linsegr:a(0, 0.02, 1, 0.4, 0)
  outs (aL * env * amp * 0.6) * 0.67, (aR * env * amp * 0.6) * 0.67
endin
</CsInstruments>
<CsScore>
i 1 0  8 110    .8
i 1 8  8 87.31  .8
i 1 16 6 130.81 .8
e
</CsScore>
</CsoundSynthesizer>
