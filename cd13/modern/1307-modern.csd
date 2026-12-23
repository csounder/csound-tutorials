<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 1307-modern.csd: An Original Zero
// Stephen Barrass. From The Csound Book, CD-ROM chapter 13. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables, built once when the orchestra is loaded
Sine@global:i = ftgen(1, 0, 8192, 10, 1)  // sine wave

instr 1
  vib:k = oscili:k(50, p4 * 10, 1)
  aout:a = pluck(0.3, 220 + vib, 220, 0, 1)
  outall aout
endin
</CsInstruments>
<CsScore>
//ins  strt  dur  rate
i 1    0     1    0.4
i 1    1     1    0
i 1    2     1    0.8
i 1    3     1    0.4
i 1    4     1    0
i 1    5     1    0.8
i 1    6     1    0.4
i 1    7     1    0
i 1    8     1    0.8
</CsScore>
</CsoundSynthesizer>
