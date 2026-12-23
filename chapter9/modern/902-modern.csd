<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 902-modern.csd: A Whole FM Synthesizer in One Line
// Brian Evans. From The Csound Book, chapter 9. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 902
  env:k = linen(1, 0.01, p3, 0.1)
  //         opcode(amp, freq, c, m, index, waveshape)
  fm:a = foscili(0.6, 100, 2, 3, 5, Sine)
  outall(fm * env)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 902  0     3
</CsScore>
</CsoundSynthesizer>
