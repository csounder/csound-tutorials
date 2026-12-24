<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-king1-modern.csd: The Shbashringer
// King. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 10
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 2048, 10, 1, 1, 1, 1, 1, .9, .8, .7, .6, .5, .4, .3, .2, .1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, 0, .5, 0, .35, 0, .17, 0, .09, 0, .045, 0)
Tab3@global:i = ftgen(3, 0, 2048, 10, 1, .5, .7, .5, .6, .5, .5, .5, .4, .5, .3, .5, .2)
Tab4@global:i = ftgen(4, 0, 2048, 7, 0, 0, 1, 128, 2, 256, 3, 512)

// orc code of an eclectic instrument i call the shbashringer

instr 1
  ipitch:i = cpspch(p4)
  loud:i = (ipitch < 440 ? 10000 : 14000)
  vib:k = line:k(ipitch * 0.02, p3, ipitch * -0.02)
  ias:k = ipitch * vib
  late:k = line:k(1, p3, 10000)
  kline:k = line:k(loud, p3, 1)
  rise1:k = line:k(1, p3, 2500)
  rise2:k = line:k(2500, p3, 1)
  rise:i = (p3 > 1 ? p3 / 3 : p3 / 6)
  dur:i = p3 / 3
  dec:i = (p3 > 2 ? p3 / 3 : p3 / 6)
  amp:k = (p3 > 1 ? 8000 : 6000)
  lamp:k = linen:k(amp, rise, dur, dec)
  a1:a = oscil:a(lamp / 4, ias, 1)                        // reed
  a2:a = oscil:a(lamp / 4, ias, 2)                        // string
  a3:a = pluck(kline, ipitch / 2, ipitch / 3, 3, 3, 0)
  a4:a = pluck(kline * 0.5, ipitch * 0.33, ipitch * 0.24, 0, 4, 0, 4)
  a5:a = pluck(late, ipitch, ipitch * 0.5, 0, 4, 1, 4)
  a6:a = fof(rise1, a4, 84, 0, 25, 0.003, 0.02, 0.007, 500, 2, 4, p3, 0.5, 2) // deceased choir boy 1
  a7:a = fof(rise2, a5, 110, 0, 55, 0.003, 0.02, 0.007, 500, 2, 4, p3, 0.5, 2) // deceased choir boy 2
  left:a = a7 + a5 + a3 + a1
  right:a = a6 + a4 + a2
  outs left / 48188, right / 48188
endin
</CsInstruments>
<CsScore>
// SCO CODE FOR A PROPER TEST DRIVE

i 1 0    1    8.00
i 1 0    1    7.00
i 1 0    .25  6.00
i 1 .25  .25  6.04
i 1 .5   .25  6.07
i 1 .75  .25  6.04
i 1 1    .25  5.00
i 1 1.25 .25  5.04
i 1 1.50 .25  5.07
i 1 1.75 .25  5.04
i 1 2    .    4.00
i 1 2.25 .    4.04
i 1 2.50 .    4.07
i 1 2.75 .    4.04
i 1 1    .5   8.04
i 1 1    .5   6.11
i 1 1.5  2    8.02
i 1 1.5  2    6.07
i 1 3.5  4    8.09
i 1 3.53 3.97 6.02
i 1 3.5  .25  9.09
i 1 3.75 .    9.11
i 1 4    .    10.00
i 1 4.25 .    10.04
i 1 4.50 .    10.07
i 1 4.75 .    10.09
i 1 5    2    11.00
e
</CsScore>
</CsoundSynthesizer>
