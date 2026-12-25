<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-fof-chord-modern.csd: Four fof Voices Slide
// Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)
Tab2@global:i = ftgen(2, 0, 1024, 8, .01, 256, .3, 256, 1, 356, 1, 156, .01)

instr 1

  gl1:k = oscil:k(cpspch(p4), 1 / p3, 2)
  kv:k = randh:k(1, 10)

  sig:a = fof(0.397, gl1 + kv, 650, 1, 40, 0.003, 0.01, 0.007, 4, 1, 1, p3)

  outall sig / 2
endin
</CsInstruments>
<CsScore>
i 1 0 10 7.11
i 1 . .  7.07
i 1 . .  7.04
i 1 . .  7.00
e
</CsScore>
</CsoundSynthesizer>
