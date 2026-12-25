<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// laz-midi-moog-modern.csd: Moog Voice for the Keyboard
// Lazzarini, Yi, ffitch, Heintz, Brandtsegg, McCurdy. From The Csound Catalog: Csound: A Sound and Music Computing System. Modern (Csound 7) style.
// From the book Csound: A Sound and Music Computing System (Springer): https://link.springer.com/book/9783319453682

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1
  cps:k = cpsmidinn(p4)
  amp:i = 0dbfs * p5 / 127
  kcf:k init 3                           // Cutoff, in multiples of the note, 1 to 9
  saw:a = vco2(amp, cps, 10)
  env:k = linenr:k(cps, 0.1, 0.1, 0.01)  // the filter opens and closes with this
  fil:a = moogladder(saw, kcf * (cps + env), 0.7)
  outall (linenr(fil, 0.01, 0.1, 0.01)) * 0.7
endin
</CsInstruments>
<CsScore>
i 1 0.0 0.38 48 100
i 1 0.4 0.38 60 80
i 1 0.8 0.38 55 90
i 1 1.2 0.38 58 80
i 1 1.6 0.38 48 100
i 1 2.0 0.38 63 90
i 1 2.4 0.38 60 80
i 1 2.8 0.38 55 90
i 1 3.2 0.38 46 100
i 1 3.6 0.38 58 80
i 1 4.0 0.38 53 90
i 1 4.4 0.38 62 80
i 1 4.8 2.4  48 100
i 1 4.8 2.4  55 90
i 1 4.8 2.4  63 90
e
</CsScore>
</CsoundSynthesizer>
