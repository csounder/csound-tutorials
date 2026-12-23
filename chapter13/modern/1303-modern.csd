<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1303-modern.csd: A 220 Hz Sine Tone, the Source for the First Examples
// Allan S. C. Lee. From The Csound Book, chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 524288, 10, 1)  // sine

instr 1303                                   // 220 Hz sine tone
  outall(oscil:a(0.6, 220, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 1303  0     10
</CsScore>
</CsoundSynthesizer>
