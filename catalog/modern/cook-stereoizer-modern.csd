<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-stereoizer-modern.csd: Stereo from Mono
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1              // EQ-Based Stereoizer

  levl:i = p4 * 1.9  // Output level

  ain:a = soundin("dl_break1.aif")

  ain = ain * levl
  a01:a = tonex(ain, 50, 2)
  hp02:a = atonex(ain, 50, 2)
  a02:a = tonex(hp02, 100, 2)
  hp03:a = atonex(ain, 100, 2)
  a03:a = tonex(hp03, 200, 2)
  hp04:a = atonex(ain, 200, 2)
  a04:a = tonex(hp04, 400, 2)
  hp05:a = atonex(ain, 400, 2)
  a05:a = tonex(hp05, 800, 2)
  hp06:a = atonex(ain, 800, 2)
  a06:a = tonex(hp06, 1600, 2)
  hp07:a = atonex(ain, 1600, 2)
  a07:a = tonex(hp07, 3200, 2)
  hp08:a = atonex(ain, 3200, 2)
  a08:a = tonex(hp08, 6400, 2)
  hp09:a = atonex(ain, 6400, 2)
  a09:a = tonex(hp09, 12800, 2)
  a10:a = atonex(ain, 12800, 2)
  outs1 a01 + a03 + a05 + a07 + a09
  outs2 a02 + a04 + a06 + a08 + a10

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl
i 1 0.00 1.47 1.00
e
</CsScore>
</CsoundSynthesizer>
