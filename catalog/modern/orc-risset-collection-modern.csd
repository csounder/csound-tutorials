<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// orc-risset-collection-modern.csd: Risset Collection
// Giorgio Zucco. From The Csound Catalog: Orchestras That Waited for a Score. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab2@global:i = ftgen(2, 0, 4096, 5, .001, 40, 1, 4056, .001)

gsig1@global:a init 0
gsig2@global:a init 0

gifn@global:i = ftgen(1, 0, 16384, 10, 1)

// Risset collection

opcode RissBell(amp:i, fqc:k, func:i):a

  gsine@global:i = ftgen(0, 0, 32768, -9, -2, 1, 1, 1, 1, 1, 1)
  // f2 0 513 5 1024 512 1
  // gisine  ftgen 0 , 0 , 513 ,5, 1024, 512, 1

  dur:i = amp
  // kamp  = klevel/11  ; scale iamp to the number of oscillators
  level:i = amp / 11
  ae1:k = expon:k(level, dur, func)
  ae2:k = expon:k((level * 0.67), (dur * 0.9), func)
  ae3:k = expon:k(level, (dur * 0.65), func)
  ae4:k = expon:k((level * 1.8), (dur * 0.55), func)
  ae5:k = expon:k((level * 2.67), (dur * 0.325), func)
  ae6:k = expon:k((level * 1.67), (dur * 0.35), func)
  ae7:k = expon:k((level * 1.46), (dur * 0.25), func)
  ae8:k = expon:k((level * 1.33), (dur * 0.2), func)
  ae9:k = expon:k((level * 1.33), (dur * 0.15), func)
  ae10:k = expon:k(level, (dur * 0.1), func)
  ae11:k = expon:k((level * 1.33), (dur * 0.075), func)

  a1:a = poscil:a(ae1, (fqc * 0.56), gsine)
  a2:a = poscil:a(ae2, (fqc * 0.56 + 1), gsine)
  a3:a = poscil:a(ae3, (fqc * 0.92), gsine)
  a4:a = poscil:a(ae4, (fqc * 0.92 + 1.7), gsine)
  a5:a = poscil:a(ae5, (fqc * 1.19), gsine)
  a6:a = poscil:a(ae6, (fqc * 1.7), gsine)
  a7:a = poscil:a(ae7, (fqc * 2), gsine)
  a8:a = poscil:a(ae8, (fqc * 2.74), gsine)
  a9:a = poscil:a(ae9, (fqc * 3), gsine)
  a10:a = poscil:a(ae10, (fqc * 3.76), gsine)
  a11:a = poscil:a(ae11, (fqc * 4.07), gsine)

  aout:a = (a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9 + a10 + a11) * 0.5

  xout aout  // write output

endop

opcode RissClar(kveloc:k, note:k):a

  gsine1@global:i = ftgen(0, 0, 512, 7, -1, 200, -0.5, 112, 0.5, 200, 1)
  gsine3@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)

  // setksmps 10
  gate:k = linenr:k(kveloc, 0, 0.2, 0.01)
  a1:a = linen:a(255, 0.085, 0.75, 100)
  a1 = poscil:a(a1, note, gsine3)
  a1 = table:a(a1 + 256, gsine1)
  xout a1 * gate
endop
opcode RissDrum(kveloc:k, note:k):a

  gtemp1@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)
  gtemp2@global:i = ftgen(0, 0, 512, 5, 4096, 512, 1)
  gtemp3@global:i = ftgen(0, 0, 512, 9, 10, 1, 0, 16, 1.5, 0, 22, 2, 0, 23, 1.5, 0)
  gtemp4@global:i = ftgen(0, 0, 512, 9, 1, 1, 0)
  gtemp5@global:i = ftgen(0, 0, 512, 5, 256, 512, 1)

  // setksmps 10

  gate:k = linenr:k(kveloc / 2, 0, 0.2, 0.01)
  i1:i = 6000 * 0.3
  i2:i = 500 * 0.1
  i3:i = 1
  i4:i = 6000 * 0.8
  i5:i = 500
  a1:a = randi:a(6000, 4000)
  a1 = poscil:a(a1, i3, gtemp2)
  a1 = poscil:a(a1, 3000, gtemp1)
  a2:a = poscil:a(i1, i3, gtemp2)
  a2 = poscil:a(a2, note * 0.01, gtemp3)
  a3:a = poscil:a(i4, i3, gtemp5)
  a3 = poscil:a(a3, note, gtemp4)
  aout:a = (a1 + a2 + a3) * 0.0001
  xout aout * gate

endop
opcode RissHarmon(kveloc:k, note:k):a
  gsine = ftgen(0, 0, 1024, 10, 1, 0, 0, 0, 0.7, 0.7, 0.7, 0.7, 0.7, 0.7)

  // setksmps 10

  gate:k = linenr:k(kveloc, 1, 2, 0.01)
  i1:i = 0.03
  i2:i = 2 * 0.03
  i3:i = 3 * 0.03
  i4:i = 4 * 0.03
  mpenv:a = linenr:a(9, 0.01, 1, 0.01)
  a1:a = oscili:a(mpenv, note, gsine)
  a2:a = oscili:a(mpenv, note + i1, gsine)
  a3:a = oscili:a(mpenv, note + i2, gsine)
  a4:a = oscili:a(mpenv, note + i3, gsine)
  a5:a = oscili:a(mpenv, note + i4, gsine)
  a6:a = oscili:a(mpenv, note - i1, gsine)
  a7:a = oscili:a(mpenv, note - i2, gsine)
  a8:a = oscili:a(mpenv, note - i3, gsine)
  a9:a = oscili:a(mpenv, note - i4, gsine)
  aout:a = ((a1 + a2 + a3 + a4 + a5 + a6 + a7 + a8 + a9) * gate) * 0.05
  xout aout
endop
opcode RissFlute(amp:k, freq:k):a

  gtemp1 = ftgen(0, 0, 512, 9, 1, 0.26, 0)
  gtemp2 = ftgen(0, 0, 512, 10, 1, 0.4, 0.2, 0.1, 0.1, 0.05)

  // setksmps 10

  k1:k = randi:k((amp * 0.01), 5)
  k1 = k1 + amp
  k2:k = poscil:k(k1, 1 / 0.24, gtemp1)
  k2 = k2 + 0.74
  a1:a = oscili:a(k2, freq, gtemp2)

  xout a1
endop

instr 1

  func:i = 1
  env:i = 2
  level:i = ampdb(p4)

  amp:k = poscil:k(level, 1 / p3, env)

  freq:i = p5

  trig:k = p6
  if trig=1 then
  a1:a = RissBell(i(amp), freq, func)
  elseif trig=2 then
  a1 = RissClar(level, freq)
  elseif trig=3 then
  a1 = RissDrum(level, freq)
  elseif trig=4 then
  a1 = RissHarmon(level, freq)
  elseif trig=5 then
  a1 = RissFlute(level, freq)
  endif

  aout:a = clip(a1, 0, ampdb(90))

  ipan:i = random:i(0, 1)
  aL:a, aR:a pan2 aout, ipan

  outs aL / 99297, aR / 99297

  vincr gsig1, aL
  vincr gsig2, aR

endin

instr 2      // reverb

  aL:a, aR:a reverbsc gsig1, gsig2, 0.8, 12000, sr, 0.5, 1

  outs aL / 99297, aR / 99297

  clear gsig1
  clear gsig2

endin
</CsInstruments>
<CsScore>
// score written for this library
i 1 0    4   76 220    1
i 1 1.2  1.4 70 440    5
i 1 2    1   70 220    2
i 1 2.8  0.6 70 100    3
i 1 3.6  1   70 330    5
i 1 4.4  0.5 70 150    3
i 1 5.2  4   76 330    1
i 1 6.4  1.4 70 495    5
i 1 7.2  1   70 330    2
i 1 8    0.6 70 100    3
i 1 8.8  1   70 330    5
i 1 9.6  0.5 70 150    3
i 1 10.4 4   76 440    1
i 1 11.6 1.4 70 550    5
i 1 12.4 1   70 275    2
i 1 13.2 0.6 70 100    3
i 1 14   1   70 330    5
i 1 14.8 0.5 70 150    3
i 1 15.6 4   76 550    1
i 1 16.8 1.4 70 660    5
i 1 17.6 1   70 220    2
i 1 18.4 0.6 70 100    3
i 1 19.2 1   70 330    5
i 1 20   0.5 70 150    3
i 1 20.8 4   76 660    1
i 1 22   1.4 70 586.52 5
i 1 22.8 1   70 330    2
i 1 23.6 0.6 70 100    3
i 1 24.4 1   70 330    5
i 1 25.2 0.5 70 150    3
i 2 0    31
e
</CsScore>
</CsoundSynthesizer>
