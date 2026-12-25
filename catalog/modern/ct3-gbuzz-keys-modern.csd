<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// ct3-gbuzz-keys-modern.csd: gbuzz on the Keyboard
// Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 10, 1)

instr 1
  cps:i = cpsmidinn(p4)
  vol:i = 0.084  // controller 7, 500 to 10000
  iamp:i = vol * p5 / 127
  atk:i = rnd(0.02) + 0.003
  ctrl:k init 0  // controller 1, 0 to .9
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp, 10, iamp * 0.2, 0.25, 0)
  amp:a = interp(kmp)
  a1:a = gbuzz(amp * 4, cps, 16, 1, ctrl, 1)
  outs a1, a1
endin
</CsInstruments>
<CsScore>
// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
