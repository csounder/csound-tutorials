<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2007-modern.csd: A Filter and Its Twin, by Convolution
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 16384, 10, 1)  // sine
Response@global:i = ftgen(2, 0, 8192, 1, "reson_10.aif", 0, 0, 0)  // 8192 samples: the impulse response of the same filter

// noise, which becomes a buzz
opcode source(pitch:i, noisy:a, buzzy:a):(a)
  harmonics:i = int(sr / pitch / 2) - 1
  xout(buzz(buzzy, pitch, harmonics, Sine, -1) + trirand:a(1) * noisy)
endop

instr 2007                                   // direct implementation
  noisy:a = linseg(0, 0.01 * p3, 0.25, 0.44 * p3, 0.25, 0.1 * p3, 0, 1, 0)
  buzzy:a = linseg(0, 0.45 * p3, 0, 0.1 * p3, 0.25, 0.44 * p3, 0.25, 0.01 * p3, 0, 1, 0)
  filtered:a = reson(source(p4, noisy, buzzy), sr / 100, sr / 5000)
  outall(balance(filtered, noisy + buzzy))
endin

instr 2008                                   // convolution
  noisy:a = linseg(0, 0.01 * p3, 0.25, 0.44 * p3, 0.25, 0.1 * p3, 0, 1, 0)
  buzzy:a = linseg(0, 0.45 * p3, 0, 0.1 * p3, 0.25, 0.44 * p3, 0.25, 0.01 * p3, 0, 1, 0)
  filtered:a = ftconv:a(source(p4, noisy, buzzy), Response, 1024)
  outall(balance(filtered, delay(noisy + buzzy, 1024 / sr)))     // ftconv answers 1024 samples later
endin
</CsInstruments>
<CsScore>
// WITH RESON
//ins   strt  dur  freq
i 2007  0     6    110.25

// WITH FTCONV
//ins   strt  dur  freq
i 2008  6     6    110.25
</CsScore>
</CsoundSynthesizer>
