<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-stepflanger-modern.csd: Sample-and-Hold Flanger
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                // Mono flanger With 'Sample1 & Hold' LFO

  levl:i = p4 * 0.2    // Output level
  idelay:i = p5 / 1000 // Delay in ms
  depth:i = p6 / 2000  // LFO depth in ms
  rate:i = p7          // LFO rate in Hz
  feed:i = p8          // Feedback (+/-)
  dry:i = p9           // Dry signal level
  imax:i = idelay + depth + 0.1

  ain:a = soundin("dl_break5.aif")

  iseed:i = rnd(1)
  alfo:a = randh:a(depth, rate, iseed)
  alfo = alfo + depth
  flange:a = flanger(ain, alfo + idelay, feed, imax)
  outall (ain * dry + flange) * levl

endin
</CsInstruments>
<CsScore>
// Delay in ms

//  Strt Leng Levl Delay Depth Rate Fdbk Dry
i 1 0.00 11   0.46 0.25  3.75  11.0 0.95 3.80
e
</CsScore>
</CsoundSynthesizer>
