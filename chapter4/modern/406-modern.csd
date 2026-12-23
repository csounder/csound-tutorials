<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 406-modern.csd: Scaling the Envelope Afterward
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 406                                    // inefficient amplitude scaling
  env:k = line(0, p3, 1)
  sig:a = oscil(0.45 * env, 440, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 406  0     10
</CsScore>
</CsoundSynthesizer>
