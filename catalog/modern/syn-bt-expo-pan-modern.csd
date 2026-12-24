<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syn-bt-expo-pan-modern.csd: Clicks That Bounce
// Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)

instr 1

  itempo:i = 100
  quarter:i = 60 / itempo
  curvetype:i = p6
  nstrnumber:i = p7
  // start  dur type   end
  exptrp:k = transeg:k(quarter * cpspch(p8), p3, curvetype, quarter * p9)
  clock:k = lfo:k(1, exptrp, 3)
  kpan:k = lfo:k(1, exptrp * 0.5, 3)
  ktrigger:k = trigger(clock, 0, 0)  // sends trigger when crosses treshold
  // trig   min maxnumb  instru  when dur  pan
  schedkwhen ktrigger, 0, 1000, nstrnumber, 0, 0.7, kpan
endin

instr 2
  panl:k = p4
  panr:k = p4 * (-1) + 1
  ampulse:a = mpulse(0.916, 0)

  outs ampulse * panl, ampulse * panr
endin
</CsInstruments>
<CsScore>
t 0 100

i 1 0 6 1 1 0 2 9.00 1

i 1 + . 1 1 >   2 8.00 1
i 1 + . 1 1 .   2 7.00 1
i 1 + . 1 1 .   2 9.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 10  2 8.00 1
i 1 + . 1 1 >   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 -10 2 8.00 1

e
</CsScore>
</CsoundSynthesizer>
