<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-drummodel-808-kick-modern.csd: Kick from a Ringing Filter
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

instr 1

  frstart:i = p4
  frend:i = p5
  attack:i = p6
  decay:i = p7
  mult:i = p8

  freq:k = expseg:k(frstart, 7, frstart, decay, frend)

  amp:k = linseg:k(0, 7 - attack, 0, attack, 1, decay, 0)

  imp:a = mpulse(0.9, 100)

  flt:a = moogvcf(imp, freq, 0.999)

  arms:a = flt * mult * amp

  outall arms * 0.86

endin
</CsInstruments>
<CsScore>
t 0 126

// Bass Drum

// instr time frstart attack   mult
//  number length frend  decay

i 1 0 20 200 10 0.01 0.3 20
i 1 1 .  .   .  .    .   .
i 1 2 .  .   .  .    .   .
i 1 3 .  .   .  .    .   .

i 1 4 . . . . . .
i 1 5 . . . . . .
i 1 6 . . . . . .
i 1 7 . . . . . .

i 1 8  . . . . . 20
i 1 9  . . . . . .
i 1 10 . . . . . .
i 1 11 . . . . . .

i 1 12 . 170 20 . 0.2 25
i 1 13 . .   .  . .   .
i 1 14 . .   .  . .   .
i 1 15 . .   .  . .   .

e
</CsScore>
</CsoundSynthesizer>
