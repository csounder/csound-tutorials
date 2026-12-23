<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 413-modern.csd: A Glide with Multiplication
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 413                                    // using multiplication
  env:k = line(2, p3, 1)
  sig:a = oscil(0.6, 440 * env, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 413  0     5
</CsScore>
</CsoundSynthesizer>
