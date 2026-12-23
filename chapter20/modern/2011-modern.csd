<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2011-modern.csd: A Sci-Fi Voice with Frequency Modulation
// R. Erik Spjut. From The Csound Book, chapter 20. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 2011                                   // FM sci-fi voice
  voice:a = soundin("Hamlet.aif")
  index:a = line(0, p3, 0.4 * 32768)         // more and more modulation
  outall(oscil(0.3, 256 - index * voice, Sine))
endin
</CsInstruments>
<CsScore>
//ins   strt  dur
i 2011  0     22
</CsScore>
</CsoundSynthesizer>
