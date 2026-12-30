<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-groovish-modern.csd: Groovish
// Jim Aikin. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 1
nchnls = 2
0dbfs = 1

seed 127

gSine@global:i = ftgen(0, 0, 8192, 10, 1)
gRevL@global:a init 0
gRevR@global:a init 0

gMetro@global:k init 0
gCtr@global:k init 0
gLineA@global:k init 0
gLineB@global:k init 0
gLineC@global:k init 0

instr gControl

  gMetro = metro(7)
  if (gMetro == 1) then
  gCtr = gCtr + 1
  endif

  ih:i = p3 * 0.5
  iq:i = p3 * 0.25
  ie:i = p3 * 0.125

  gLineA = linseg:k(1, ie, 0, iq, 1, ie, 0, ih, 1)
  gLineB = linseg:k(1, iq, 0, iq, 1, iq, 0, iq, 1)
  gLineC = linseg:k(0, ie, 1, ie, 0, ie, 1, ie, 0, ie, 1, ie, 0, ie, 1, ie, 0)

endin

instr SourceA

  div:k = oscil:k(2, 0.2, gSine, 0.2)
  div = int(div + 5) - int(gLineC * 3)
  trig:k init 0

  if ((gCtr % div == 0) && (gMetro == 1)) then
  trig = 1
  else
  trig = 0
  endif

  schedkwhen trig, 0, 12, 11, 0, 0.2 + (0.2 * gLineB), 100, 0.5, 0.7

endin

instr SourceB

  div:k = oscil:k(2, 0.17, gSine, 0.7)
  div = int(div + 4) + int(gLineC * 3)
  trig:k init 0

  if ((gCtr % div == 0) && (gMetro == 1)) then
  trig = 1
  else
  trig = 0
  endif

  schedkwhen trig, 0, 12, 12, 0, 0.2, 200, 0.3, 0.4, 1, 1, 1.2

endin

instr SourceC

  div:k = oscil:k(1.5, 0.143, gSine)
  div = int(div + 3) + int(gLineC * 3)
  trig:k init 0

  if ((gCtr % div == 0) && (gMetro == 1)) then
  trig = 1
  else
  trig = 0
  endif

  schedkwhen trig, 0, 12, 12, 0, 0.2, 300, 0.05, 0.1, 1, 3, 0.7

endin

instr SourceD

  div:k = oscil:k(2.5, 0.23, gSine)
  div = int(div + 4) + int(gLineC * 3)
  trig:k init 0

  if ((gCtr % div == 0) && (gMetro == 1)) then
  trig = 1
  else
  trig = 0
  endif

  schedkwhen trig, 0, 12, 12, 0, 0.2, 400, 0.7, 0.4, 2, 1, 0.4

endin

instr SourceE

  div:k = oscil:k(2, 0.09, gSine)
  div = int(div + 5) - int(gLineC * 3)
  trig:k init 0

  if ((gCtr % div == 0) && (gMetro == 1)) then
  trig = 1
  else
  trig = 0
  endif

  schedkwhen trig, 0, 12, 11, 0, 0.2, 500, 0.95, 0.1

endin

instr 11  // a sine tone generator

  LineB:i = i(gLineB)
  bp1:i = 0.3 + (LineB * 0.4)
  bp2:i = 0.2 + (LineB * 0.1)
  bp3:i = 0.1 + (LineB * 0.04)

  irand:i = random:i(0, 1)
  if (irand > bp1) then
  freq_offset:i = 0
  elseif (irand > bp2) then
  freq_offset = 150
  elseif (irand > bp3) then
  freq_offset = 225
  else
  freq_offset = 300
  endif

  amprand:i = random:i(0.11, 0.23)

  LineA:i = i(gLineA)
  atk:i = 0.002 + (0.1 - (0.1 * LineA))

  kline:k = linsegr:k(0, atk, amprand, p3, amprand * 0.25, p6, 0)
  sig:a = oscil:a(kline, p4 + freq_offset, gSine)
  aL:a, aR:a pan2 sig, p5

  gRevL = gRevL + aL
  gRevR = gRevR + aR
  outs aL, aR

endin

instr 12  // a more crisp tone generator

  irand:i = random:i(0, 1)
  if (irand > 0.5) then
  freq_offset:i = 0
  elseif (irand > 0.3) then
  freq_offset = 150
  elseif (irand > 0.1) then
  freq_offset = 225
  else
  freq_offset = 300
  endif

  amprand:i = random:i(0.07, 0.17)
  amp:i = amprand * p9 * 1.1
  ndexrand:i = random:i(0.2, 0.3)

  LineA:i = i(gLineA)
  atk:i = 0.002 + (0.02 - (0.02 * LineA))

  ndexstart:i = ndexrand + (LineA * 0.5)
  ndexend:i = ndexstart * 0.3
  index:k = line:k(ndexrand, p3, ndexend)

  kline:k = linsegr:k(0, atk, amp, p3, amp * 0.25, p6, 0)
  sig:a = foscil(kline, p4 + freq_offset, p7, p8, index, gSine)
  aL:a, aR:a pan2 sig, p5

  gRevL = gRevL + (aL * (gLineB + 1))
  gRevR = gRevR + (aR * (gLineB + 1))
  outs aL, aR

endin

instr Reverb

  amp:i = 0.6
  nlevel:i = 0.4
  size:i = 0.75
  cutoff:i = 2000
  outL:a, outR:a reverbsc gRevL * nlevel, gRevR * nlevel, size, cutoff

  gRevL = 0
  gRevR = 0

  outs outL * amp, outR * amp

endin
</CsInstruments>
<CsScore>
i "gControl" 0 121
i "SourceA"  0 120
i "SourceB"  0 120
i "SourceC"  0 120
i "SourceD"  0 120
i "SourceE"  0 120
i "Reverb"   0 123
</CsScore>
</CsoundSynthesizer>
