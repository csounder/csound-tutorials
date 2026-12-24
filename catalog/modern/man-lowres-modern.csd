<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// man-lowres-modern.csd: Lowres
// Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 16384, 10, 1)

instr 1

  res:k = p4
  sig:a = vco(0.2, 220, 1)      // sawtooth

  cut:k = line:k(1000, p3, 10)  // note: kcut is not in Hz
  as:a = lowres(sig, cut, res)  // note: kres is not in dB
  aout:a = balance(as, sig)     // avoid very loud sounds
  outs aout, aout

endin
</CsInstruments>
<CsScore>
// a sine

i 1 0 4 3
i 1 + 4 30
i 1 + 4 60
e
</CsScore>
</CsoundSynthesizer>
