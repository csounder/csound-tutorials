<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 408-modern.csd: FM That Never Changes
// Paris Smaragdis. From The Csound Book, chapter 4. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 408                                    // redundant FM
  mod:a = oscil(15000, 440, Sine)            // a deviation of 15000 Hz
  sig:a = oscil(0.45, 440 + mod, Sine)
  outall(sig)
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 408  0     2
</CsScore>
</CsoundSynthesizer>
