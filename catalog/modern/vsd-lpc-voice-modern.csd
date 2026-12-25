<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// vsd-lpc-voice-modern.csd: Virtual Sound: Linear Prediction
// Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Modern (Csound 7) style.
// From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)

// lpc1.orc
instr 1
  timpnt:k = line:k(0, p3, 3)  // read the entire analysis file through
  rmsr:k, rmso:k, err:k, cps:k lpread timpnt, "sing.lpc"
  // if kerr < 0.3 then we should use a voiced (harmonic) sound     ; source, else we should use an unvoiced sound source (white     ; noise)
  if err < 0.3 kgoto vocal     // if true jump to "vocal"
  ecc:a = rand:a(rmso)         // else generate noise excitation
  kgoto okecc                  // and jump to the "okecc"
vocal:
  ecc = oscil:a(rmso, cps, 2)  // voiced (harmonic) excitation
okecc:
  aout:a = lpreson(ecc)        // resynthesis
  outall (aout * 0.01) / 50412 // it is useful to scale the output to avoid possible ;saturation
endin
</CsInstruments>
<CsScore>
// lpc1.sco
// create a function table with 20 harmonic components (for voiced excitation)
i 1 0   3
i 1 3.2 6
</CsScore>
</CsoundSynthesizer>
