<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1701-modern.csd: Four Beeps a Second
// Russell Pinkston. From The Csound Book, chapter 17. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine

instr 1701                                   // periodic reinitialization
start:
  timout 0, 0.25, sound                      // go to sound for a quarter of a second, and then ...
  reinit start                               // ... start everything again from the timout
sound:
  env:k = linen(p4, 0.02, 0.25, 0.1)
  outall(oscili:a(env, 1000, Sine))
endin                                        // reinit ends here, if there is no rireturn
</CsInstruments>
<CsScore>
//ins   strt  dur  amp
i 1701  0     4    0.6
</CsScore>
</CsoundSynthesizer>
