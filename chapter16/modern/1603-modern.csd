<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1603-modern.csd: A Basic FM Bell
// John ffitch. From The Csound Book, chapter 16. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i       = ftgen(1, 0, 8192, 10, 1)  // sine
Loudness@global:i   = ftgen(2, 0, 1024, 5, 1, 1024, .01)  // amplitude envelope
Brightness@global:i = ftgen(3, 0, 1024, 5, 1, 1024, .001)  // index envelope

instr 1603                                   // basic FM bell
  pitch:i = cpspch(p5)
  carrier:i = pitch * 5                        // the ratio of 5 to 7 is inharmonic
  modulator:i = pitch * 7
  env:a = oscili(p4, 1 / p3, Loudness)
  index:a = oscili(10, 1 / p3, Brightness)
  mod:a = oscili(index * modulator, modulator, Sine)
  outall(oscili(env, carrier + mod, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp  pch
i 1603  0     15   0.9  5.09
</CsScore>
</CsoundSynthesizer>
