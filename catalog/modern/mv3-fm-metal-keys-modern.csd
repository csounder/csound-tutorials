<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-fm-metal-keys-modern.csd: FM Fifteen to Fifteen
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)

instr 1
  num:i = p4
  cps:i = cpsmidinn(p4)

  amp:k init 0.171  // controller 16, 0 to 10000
  car:k init 15.5   // controller 18, 1 to 30
  mod:k init 15.5   // controller 19, 1 to 30
  indx:k init 15    // controller 17, 0 to 30

  sig:a = foscil(amp, cps, int(car), int(mod), indx, 1)
  mgate:k = linsegr:k(0, 0.01, 1, 0.25, 0)
  outall sig * mgate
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
