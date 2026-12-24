<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lowresx-modern.csd: Lowres in Layers
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  res:k = p4
  numlayer:i = 4

  env:k = linseg:k(0, p3 * 0.1, 1, p3 * 0.8, 1, p3 * 0.1, 0) // envelope
  sig:a = vco(0.3 * env, 220, 1)                          // sawtooth
  cut:k = line:k(30, p3, 1000)                            // note: kcut is not in Hz
  alx:a = lowresx(sig, cut, res, numlayer)                // note: kres is not in dB
  aout:a = balance(alx, sig)                              // avoid very loud sounds
  outs aout, aout

endin
</CsInstruments>
<CsScore>
// sine wave

i 1 0 5 1
i 1 + 5 3
i 1 + 5 20
e
</CsScore>
</CsoundSynthesizer>
