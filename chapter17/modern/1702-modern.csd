<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1702-modern.csd: Four Beeps a Second from an Oscillator
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine
Envelope@global:i = ftgen(2, 0, 512, 7, 0, 41, 1, 266, 1, 205, 0)  // linear envelope shape

instr 1702                                   // amplitude modulation with an LFO
  env:k = oscil(p4, 4, Envelope)             // the shape of a beep, 4 times a second
  outall(oscili:a(env, 1000, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp
i 1702  0     4    0.6
</CsScore>
</CsoundSynthesizer>
