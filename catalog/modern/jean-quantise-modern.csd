<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jean-quantise-modern.csd: Quantize a Control
// Jeanette C. From The Csound Catalog: Jeanette C. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 32768, 10, 1)
Tab2@global:i = ftgen(2, 0, 2, -2, 4, 5)
Tab4@global:i = ftgen(4, 0, 12, -2, 1, 1.1225, 1.1225, 1.2599, 1.3348, 1.3348, 1.4983, 1.4983, 1.6818, 1.6818, 1.8877, 2)
Tab5@global:i = ftgen(5, 0, 12, -2, 1, 1.1225, 1.1892, 1.1892, 1.3348, 1.3348, 1.4983, 1.5874, 1.5874, 1.7818, 1.7818, 2)

opcode m_kquantise(sig:k, kmode:k, step:k, quality:k, param:k, fn_scales:i):(k, k)

  quality = limit:k(quality, 0, 1)
  if kmode == 0 kgoto Bypass
  if kmode == 1 kgoto Linear
  if kmode == 2 kgoto Multiply
  if kmode == 3 kgoto Scale

  // Bypass mode, copy input to output
Bypass:
  kout:k = sig
  trig:k = 0
  kgoto Output

  // Linear mode
Linear:
  kout = sig + (round(sig / step) * step - sig) * quality
  trig = changed(kout)
  kgoto Output

  // Multiply mode
Multiply:
  quant:k = step * param
  kout = sig + (round(sig / quant) * quant - sig) * quality
  trig = changed(kout)
  kgoto Output

  // Scale mode
Scale:
  if changed(sig) == 1 then  // only process if ksig changes
  // Calculate the octave and 12-tone equal-tempered note
  relativenote:k = log2(sig / param)
  koctave:k = 2^(int(relativenote))
  note:k = round(frac(relativenote) * 12)
  scalefn:k = tablei:k(step, fn_scales, 0, 0, 1)
  realnote:k = tablekt:k(note, scalefn, 0)
  kout = param * koctave * realnote
  endif
  trig = changed(kout)

  // Output the signal and trigger
Output:
  xout kout, trig
endop

instr 1
  // Create a rising exponential curve
  ifm:k = expon:k(1, p3, 4)
  ifm = ifm * 110            // Multiply by base frequency

  // Set m_kquantise parameters
  kmode:k = p4
  step:k = p5
  quality:k = p6
  param:k = p7
  ifn:i = 2                  // The scales function table
  // Quantise the control signal
  kfm:k, trig:k m_kquantise ifm, kmode, step, quality, param, ifn
  a1:a = oscil:a(1, kfm, 1)
  outs a1 * 0.85, a1 * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 10 1 20 1  1
i 1 + .  1 20 .5 1
i 1 . .  2 2  1  13.75
i 1 . .  2 4  1  13.75
i 1 . .  3 0  1  27.5
i 1 . .  3 1  1  27.5
e
</CsScore>
</CsoundSynthesizer>
