<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// rst-wobble-bass-keys-modern.csd: Wobble Bass for the Keyboard
// Thorin Kerr and Rory Walsh. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab99@global:i = ftgen(99, 0, 2, 2, -80, 1)
Tab1@global:i = ftgen(1, 0, 4096, 10, 1)
Tab2@global:i = ftgen(2, 0, 4096, 10, 1, .4, .5)
Tab3@global:i = ftgen(3, 0, 4096, 10, 0, 1, 1, 1, 1, .4, .5)
Tab4@global:i = ftgen(4, 0, 4096, 10, 1, .5)
Tab5@global:i = ftgen(5, 0, 4096, 5, 0.01, 1, 1, 4095, 0.01)
Tab6@global:i = ftgen(6, 0, 4096, 10, 1)
Tab7@global:i = ftgen(7, 0, 4096, 7, 0, 2040, .2, 20, 1, 1024, .4, 100, 0)
Tab8@global:i = ftgen(8, 0, 4096, 10, 1, .1, .1, 1, .4, .5)
Tab9@global:i = ftgen(9, 0, 4096, 10, 1, 1, 1, 1, .4, .5, 1, .4, .5)
Tab10@global:i = ftgen(10, 0, 4096, 10, 1, 1, 1, 1, 1, .4, .5, .4, .5)

// Initialize the global variables.

// ported to the Csound list by Thorin Kerr.
// Ported to Cabbage on the 18th of March, 2016

g_cubicb@global:i = ftgen(0, 0, 512, 8, 0, 128, 1, 128, 0, 256, 0)
g_cosine@global:i = ftgen(0, 0, 16384, 11, 1, 1)
gFilterEnv@global:i = ftgen(98, 0, 1024, 27, 0, 0, 100, 1, 500, 0.5, 800, 0.5, 1024, 0)
gActivateRMS@global:k init 0

instr 1
  gActivateRMS = 1
  Wobble:k init 0     // ychan0

  WobbleAmp:k init 0  // xchan0
  // printk2 kWobbleAmp

  wobbler:k = oscil3(WobbleAmp, Wobble, 1) + 0.5

  res1:a = gbuzz((p5 / 127 * 0dbfs), cpsmidinn(p4) + (jspline:k(1.7, 0.2, 7.7) * 1), 8, 1, wobbler, g_cosine)
  res2:a = gbuzz((p5 / 127 * 0dbfs), (cpsmidinn(p4) / 2) + (jspline:k(1.5, 2.5, 3) * 1), 8, 2, wobbler, g_cosine)

  res3:a = distort(res1, (wobbler + 0.1) * 2.3, g_cubicb)

  res:a = ((res1 + (res2 * 2) + res3)) / 3

  // adeclick linseg 0, 0.002, 1, p3-0.005, 1, 0.003, 0
  // ares = ares * adeclick

  Env:k = madsr:k(0.01, 0.2, 0.6, 0.01)

  res = res * 1
  outs (res * Env) * 0.45, (res * Env) * 0.45

  Rel:k = release()
  gActivateRMS = Rel == 1 ? 0 : 1

endin
</CsInstruments>
<CsScore>
// causes Csound to run for about 7000 years...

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
