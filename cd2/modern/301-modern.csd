<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 301-modern.csd: FOF without Control
// Michael Berry. From The Csound Book, CD-ROM chapter 2. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4097, 10, 1)  // sine wave
Rise@global:i = ftgen(2, 0, 1025, 5, .0001, 1024, 1)  // attack of a formant

instr 301
  sig:a = fof(0.5, p4, p5, 0, 40, 0.003, 0.02, 0.007, 200, 1, 2, p3)
  outall sig
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  freq  form
i 301  0     10   300   650
</CsScore>
</CsoundSynthesizer>
