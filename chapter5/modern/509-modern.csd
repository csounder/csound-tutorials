<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 509-modern.csd: A Repeated Section That Changes
// John ffitch. From The Csound Book, chapter 5. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 4096, 10, 1)  // sine

instr 509
  amp:i = p4
  freq:i = cpspch(p5)

  env:k = expon(amp, p3, 0.0000003)
  outall(foscil(env, freq, 1, 3, 11, Sine))
endin
</CsInstruments>
<CsScore>
r3 CNT
// ins  strt  dur               amp   pch
i 509  0     [0.3*$CNT.]       0.3   6.00
i 509  +     [($CNT./3)+0.2]   0.45  7.00
s
</CsScore>
</CsoundSynthesizer>
