<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 405-modern.csd: Vibrato at the Control Rate
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 405                                    // k-rate vibrato
  vib:k = oscil(5, 1, Sine)
  sig:a = oscil(0.45, 440 + vib, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 405  0     10
</CsScore>
</CsoundSynthesizer>
