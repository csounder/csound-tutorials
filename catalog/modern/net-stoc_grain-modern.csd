<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-stoc_grain-modern.csd: Stochastic Granulator
// Bezko. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 8192, 10, 1)  // WAVE OF THE GRAIN
Tab2@global:i = ftgen(2, 0, 8192, 20, 2)  // ENVELOPE OF THE GRAIN

// s tochastic---granulator

instr 1

  // change this!!

  iseed:i = 0.8765

  // stochastic generators, don't touch!!!

  pdur:k = rand:k(1, iseed * 0.243)
  pfreq:k = rand:k(1, iseed * 0.734)
  pint:k = rand:k(1, iseed * 0.452)
  ppan:k = rand:k(1, iseed * 0.634)
  pjou:k = rand:k(1, iseed * 0.824)
  pphs:k = rand:k(1, iseed * 0.951)

  // variables, replace p by whatever

  gfs:k = p4   // maximum frequency (HZ)
  gfi:k = p5   // minimum frequecy (HZ)

  gvs:k = p6   // maximum speed(grain/second) (HZ)
  gvi:k = p7   // minimum speed (HZ)

  gis:k = p8   // (maximum intensity) (0-->16000)
  gii:k = p9   // (minimum intensity)
  gps:k = p10  // (panning spread, 0=center 1=random panning)
  gjs:k = p11  // (density (probability that the grain is played 0->1)

  // mathematical conversions don't touch!!!!

  idur:k = 1 / exp(log((gvi)) + abs((pdur)) * (log((gvs)) - log((gvi))))

chicoutimi:

  dur:i = int(i(idur) * kr) / kr
  freq:i = exp(log(i(gfi)) + abs(i(pfreq)) * (log(i(gfs)) - log(i(gfi))))
  iint:i = exp(log(i(gii)) + abs(i(pint)) * (log(i(gis)) - log(i(gii))))
  ipan:i = i(ppan)
  jou:i = abs(i(pjou))
  dens:i = i(gjs)
  iphs:i = abs(i(pphs))
  spa:i = i(gps)
  amp:i = (jou < dens ? iint : 0)

  timout 0, abs(dur), montreal

  reinit chicoutimi

montreal:

  ind:a = line:a(0, dur, 1)
  env:a = tablei:a(ind, 2, 1, 0, 0)
  sig:a = oscili:a(amp * env, freq, 1, iphs)

  outs (sig * (1 + ipan * spa)) / 32768, (sig * (1 - ipan * spa)) / 32768
endin
</CsInstruments>
<CsScore>
i 1 0  2 100   10    100 20  16000 10000 1 .5
i 1 2  2 100   500   100 200 16000 1000  0 .1
i 1 4  4 200   1000  50  300 8000  7000  1 1
i 1 6  2 300   400   90  100 8000  100   0 .8
i 1 8  2 1000  10000 50  100 16000 100   1 .2
i 1 10 2 10    20000 200 300 16000 15000 0 .3
i 1 12 2 800   1000  10  20  16000 10000 1 .5
i 1 14 2 400   500   100 200 16000 1000  0 .1
i 1 16 4 300   1500  150 300 8000  7000  1 1
i 1 18 2 100   700   75  100 8000  100   0 .8
i 1 20 2 9000  10000 300 400 16000 100   1 .2
i 1 22 2 10000 20000 50  500 16000 15000 0 .3
E
</CsScore>
</CsoundSynthesizer>
