<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-butter-keys-modern.csd: A Soft Low-Pass on the Keys
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, -1, 1024, 1)

instr 1
  cps:i = cpsmidinn(p4)
  vol:i = 0.247     // controller 7, 500 to 10000
  iamp:i = vol * p5 / 127

  atk:i = rnd(0.02) + 0.003

  ctrl:k init 5010  // controller 10, 20 to 10000
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp, 10, iamp * 0.2, 2, 0)
  amp:a = interp(kmp)

  a1:a = oscili:a(amp, cps, 1)
  a1 = butterlp(a1, ctrl)
  a1 = butterlp(a1, ctrl)
  a1 = butterlp(a1, ctrl)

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
