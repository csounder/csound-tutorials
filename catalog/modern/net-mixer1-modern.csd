<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-mixer1-modern.csd: Mixer and Panner
// Garth Molyneux. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 7, 1, 512, 1)
Tab2@global:i = ftgen(2, 0, 512, 7, 0, 512, 0)
Tab3@global:i = ftgen(3, 0, 512, 7, .5, 512, .5)
Tab4@global:i = ftgen(4, 0, 513, 7, 1, 512, 0, 1, 0)
Tab5@global:i = ftgen(5, 0, 513, 7, 0, 512, 1, 1, 1)
Tab6@global:i = ftgen(6, 0, 513, 7, 1, 256, 0, 256, 1, 1, 1)
Tab7@global:i = ftgen(7, 0, 513, 7, 0, 256, 1, 256, 0, 1, 0)
Tab8@global:i = ftgen(8, 0, 513, 7, .5, 63, .95, 50, 0, 50, .3, 50, .85, 50, .80, 50, .03, 50, 1, 50, .12, 50, .10, 50, .5)
Tab9@global:i = ftgen(9, 0, 513, 7, .5, 63, .95, 50, .02, 50, .3, 50, .85, 50, .80, 50, .06, 50, .98, 50, .03, 50, .10, 50, .5)
Tab10@global:i = ftgen(10, 0, 513, 7, 1, 256, 1, 1, 0, 256, 0)

// master mixer and panner
// p3 = duration
// p4 = amplitude factor for signal
// p5 = panning function for signal
// p6 = envlpx attack for signal
// p7 = envlpx decay for signal
// p8 = soundin file number
// p9 = skiptime

instr 1
  a1:a = soundin("guitar.aif", p9)
  env:k = envlpx:k(p4, p6, p3, p7, 5, 1, 0.01)
  sig:a = a1 * env
  ramp:k = oscil1i(0.0, 1, p3, p5)
  facl:k = sqrt(ramp)
  facr:k = sqrt(1 - ramp)
  lft:a = sig * facl
  rght:a = sig * facr
  outs lft, rght
endin
</CsInstruments>
<CsScore>
// MASTER MIXER AND PANNER SCORE
// P3 = DURATION
// P4 = AMPLITUDE FACTOR FOR SIGNAL
// P5 = PANNING FUNCTION FOR SIGNAL
// P6 = ENVLPX ATTACK FOR SIGNAL
// P7 = ENVLPX DECAY FOR SIGNAL
// P8 = SOUNDIN FILE NUMBER
// P9 = SKIPTIME
// FUNCTIONS
// ALL LEFT
// ALL RIGHT
// MIDDLE
// LEFT TO RIGHT
// RIGHT TO LEFT
// LEFT TO RIGHT TO LEFT
// RIGHT TO LEFT TO RIGHT
// ALL OVER THE PLACE
// ALSO ALL OVER THE PLACE
// ALL LEFT THEN ALL RIGHT
// INSTRUMENT CARDS
i 1 0.00 3.00 0.50 4 0.010 0.010 5 0.0000
i 1 2.00 3.00 0.70 5 0.010 0.010 5 0.1000
i 1 5.00 3.00 0.30 8 0.010 0.010 5 0.3000
e
</CsScore>
</CsoundSynthesizer>
