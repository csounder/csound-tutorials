<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// floss-05d01-modern.csd: One Echo
// Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// Example by Iain McCurdy

gSine@global:i = ftgen(0, 0, 2^12, 10, 1)  // a sine wave

instr 1
  // create an input signal
  kEnv:k = loopseg(0.5, 0, 0, 0, 0.0005, 1, 0.1, 0, 1.9, 0)
  Cps:k = randomh:k(400, 600, 0.5)
  aEnv:a = interp(kEnv)
  Sig:a = poscil:a(aEnv, Cps, gSine)

  // create a delay buffer
  BufOut:a delayr 0.3
  delayw Sig

  // send audio to output (input and output to the buffer are mixed)
  outall (Sig + (BufOut * 0.2)) * 0.85
endin
</CsInstruments>
<CsScore>
i 1 0 25
e
</CsScore>
</CsoundSynthesizer>
