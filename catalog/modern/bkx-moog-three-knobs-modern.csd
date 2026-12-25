<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// bkx-moog-three-knobs-modern.csd: Moog Filter with Three Knobs
// Unknown author. From The Csound Catalog: Books, Concerts and Workshops. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gsin@global:i = ftgen(1, 0, 16384, 10, 1)

// turn default MIDI routing off

// route note events on channel 1 to instr 1

// Define MIDI controllers

instr 1
  iscale:i = 0dbfs
  amp:i = 0dbfs * p5 / 127
  cps:i = cpsmidinn(p4)

  vol:k init 0.5        // controller 21, 0 to 1

  filtfrq:k init 4000   // controller 22, 0 to 8000
  filtres:k init 0.475  // controller 23, .2 to .75

  frqmod:k = madsr:k(0.001, 0.3, 0.5, 0.6)
  ampenv:k = madsr:k(0.01, 0.2, 0.6, 0.5)

  osc:a = vco(ampenv, cps, 1)
  filt:a = moogvcf(osc, 100 + (filtfrq * frqmod), filtres, iscale)

  outall filt * (amp * vol)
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
