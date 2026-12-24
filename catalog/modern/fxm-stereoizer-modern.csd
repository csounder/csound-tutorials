<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// fxm-stereoizer-modern.csd: Stereoizer
// Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

instr 1                                  // EQ-Based Stereoizer
  ain:a = diskin2:a("fox.wav", 1, 0, 1)  // the live input
  a01:a = tonex(ain, 50, 2)
  a02:a = atonex(ain, 50, 2)
  a02 = tonex(a02, 100, 2)
  a03:a = atonex(ain, 100, 2)
  a03 = tonex(a03, 200, 2)
  a04:a = atonex(ain, 200, 2)
  a04 = tonex(a04, 400, 2)
  a05:a = atonex(ain, 400, 2)
  a05 = tonex(a05, 800, 2)
  a06:a = atonex(ain, 800, 2)
  a06 = tonex(a06, 1600, 2)
  a07:a = atonex(ain, 1600, 2)
  a07 = tonex(a07, 3200, 2)
  a08:a = atonex(ain, 3200, 2)
  a08 = tonex(a08, 6400, 2)
  a09:a = atonex(ain, 6400, 2)
  a09 = tonex(a09, 12800, 2)
  a10:a = atonex(ain, 12800, 2)
  outs a01 + a03 + a05 + a07 + a09, a02 + a04 + a06 + a08 + a10
endin
</CsInstruments>
<CsScore>
//  Strt Leng  Levl
i 1 0.00 21.47 1.00
</CsScore>
</CsoundSynthesizer>
