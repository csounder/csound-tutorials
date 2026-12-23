<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1703-modern.csd: Beeps that Slow Down
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i     = ftgen(1, 0, 8192, 10, 1)  // sine
Envelope@global:i = ftgen(2, 0, 512, 7, 0, 41, 1, 266, 1, 205, 0)  // linear envelope shape

instr 1703                                   // reinit with a phrase envelope
  phrase:k = linen(1, p3 * 0.5, p3, p3 * 0.5)     // gradual rise and fall over the whole note
  gap:k = line(0.1, p3, 1)                        // from ten beeps a second to one
start:
  timout 0, i(gap), sound
  reinit start
sound:
  env:k = oscil1(0, p4, 0.1, Envelope)            // every beep lasts a tenth of a second
  outall(oscili:a(env, 1000, Sine) * phrase)
endin
</CsInstruments>
<CsScore>
//ins   strt  dur  amp
i 1703  0     4    0.3
</CsScore>
</CsoundSynthesizer>
