<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2012-modern.csd: A Sci-Fi Voice with Amplitude Modulation
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 2012                                   // AM sci-fi voice
  freq:a = expseg(8000, p3, 40)              // the carrier falls from 8000 Hz to 40
  voice:a = soundin("Hamlet.aif")
  outall(voice * oscil:a(0.98, freq, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2012  0     22
</CsScore>
</CsoundSynthesizer>
