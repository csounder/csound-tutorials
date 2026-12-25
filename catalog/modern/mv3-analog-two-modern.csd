<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mv3-analog-two-modern.csd: Analog Synth, Left and Right
// Unknown author. From The Csound Catalog: Catalog 3.0: Models. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 1024, 7, -1, 1024, 1)

gsin@global:i = ftgen(2, 0, 4096, 10, 1)

instr 1
  amp:i = 0.632 * p5 / 127
  cps:i = cpsmidinn(p4)
  filtfrq:k init 5039.37  // controller 12, 0 to 10000
  filtres:k init 0.50315  // controller 13, .1 to .9
  pwm:k init 0.508898     // controller 10, .01 to 1
  pwm = port(pwm, 0.1)
  ampenv:k = madsr:k(0.01, 0.2, 0.6, 0.5)
  osc:a = vco(ampenv, cps, 2, pwm, 2, 0.1)
  filt:a = moogvcf(osc, 100 + filtfrq, filtres)
  outall filt * amp
endin

instr 2
  cps:i = cpsmidinn(p4)
  vol:i = 0.171           // controller 7, 500 to 10000
  iamp:i = vol * p5 / 127

  atk:i = rnd(0.02) + 0.003

  ctrl:k init 5049.29     // controller 10, 20 to 10000
  kmp:k = linsegr:k(0, atk, iamp, 1, iamp, 10, iamp * 0.2, 2, 0)
  amp:a = interp(kmp)

  a1:a = oscili:a(amp, cps, 1)
  a1 = butterlp(a1, ctrl)
  a1 = butterlp(a1, ctrl)
  a1 = butterlp(a1, ctrl)

  outall a1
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

// a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
