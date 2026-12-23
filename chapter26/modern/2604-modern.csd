<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2604-modern.csd: A Convolution Reverb
// R. Erik Spjut. From The Csound Book, chapter 26. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
GaussReverb@global:i = ftgen(1, 0, 0, -1, "gaussReverb.aif", 0, 0, 0)  // a reverb of Gaussian noise

instr 2604                                   // mix reverb, delay and darken
  start:i = 0.02                               // the reverb starts 20 ms after the sound
  ratio:i = 0.3                                // ratio of the reverb to the direct sound
  voice:a = soundin(p5)
  room:a = tone(delay(ftconv:a(voice, p6, 1024), start), 1000)            // delay and darken it
  outall((delay(voice, 1024 / sr) + room * p4 * ratio) * 0.7)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  scale  signal     response
i 2604  0     6    .1     "fox.aif"  1
</CsScore>
</CsoundSynthesizer>
