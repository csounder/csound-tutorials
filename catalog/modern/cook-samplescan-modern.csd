<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cook-samplescan-modern.csd: Random Crossfade through Eight Sounds
// Steven Cook. From The Csound Catalog: Cook Collection. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 4096, -7, 1, 512, 0, 3072, 0, 512, 1)  // 1/4 Linear crossfade

instr 1        // 8-way Interpolating Scanner (random crossfader)

  levl:i = p4  // Output level
  rate:i = p5  // Random rate

  dclick:k = linseg:k(0, 0.002, 1, p3 - 0.004, 1, 0.002, 0)
  iseed:i = rnd(1)
  krnd:k = randi:k(0.5, rate, iseed)
  krnd = sqrt(krnd + 0.5)
  rnd1:k = table:k(krnd, 1, 1, 0, 1)
  rnd2:k = table:k(krnd, 1, 1, 0.125, 1)
  rnd3:k = table:k(krnd, 1, 1, 0.250, 1)
  rnd4:k = table:k(krnd, 1, 1, 0.375, 1)
  rnd5:k = table:k(krnd, 1, 1, 0.500, 1)
  rnd6:k = table:k(krnd, 1, 1, 0.625, 1)
  rnd7:k = table:k(krnd, 1, 1, 0.750, 1)
  rnd8:k = table:k(krnd, 1, 1, 0.875, 1)
  in1:a = diskin:a("dl_break1.aif", 1, 0, 1)
  in2:a = diskin:a("hamlet.aif", 1, 0, 1)
  in3:a = diskin:a("guitar.aif", 1, 0, 1)
  in4:a = diskin:a("perotin.aif", 1, 0, 1)
  in5:a = diskin:a("marimba.aif", 1, 0, 1)
  in6:a = diskin:a("stoneflute.aif", 1, 0, 1)
  in7:a = diskin:a("dl_break3.aif", 1, 0, 1)
  in8:a = diskin:a("brahms.aif", 1, 0, 1)
  in1 = in1 * rnd1
  in2 = in2 * rnd2
  in3 = in3 * rnd3
  in4 = in4 * rnd4
  in5 = in5 * rnd5
  in6 = in6 * rnd6
  in7 = in7 * rnd7
  in8 = in8 * rnd8
  aout:a = sum:a(in1, in2, in3, in4, in5, in6, in7, in8)
  outall aout * dclick * levl

endin
</CsInstruments>
<CsScore>
//  Strt Leng Levl Rate
i 1 0.00 4.00 1.00 8.00
e
</CsScore>
</CsoundSynthesizer>
