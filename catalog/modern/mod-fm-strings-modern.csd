<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// mod-fm-strings-modern.csd: FM Strings after Dodge
// Garth Molyneux. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab1@global:i = ftgen(1, 0, 512, 10, 1)
Tab2@global:i = ftgen(2, 0, 513, 7, 0, 513, 1)
Tab3@global:i = ftgen(3, 0, 513, 7, 1, 513, 0)
Tab4@global:i = ftgen(4, 0, 513, 7, 0, 400, 1, 113, .8)
Tab5@global:i = ftgen(5, 0, 513, 7, 0, 200, .56, 250, 1, 63, .85)
Tab6@global:i = ftgen(6, 0, 513, 5, .001, 62, .95, 61, .55, 200, 1, 190, .86)
Tab7@global:i = ftgen(7, 0, 513, 5, .001, 200, .95, 156, .7, 157, 1)

gDelL@global:a init 
gDelR@global:a init 

gRvbL@global:a init 
gRvbR@global:a init 

alwayson "Reverb"
alwayson "Delay"

// FMSTRINGS       FM Strings based on Dodge's "Computer Music" Text
// Designed by Garth Molyneux
// University of Texas at Austin Computer Music Studio
// p5     =        frequency in pch
// p6     =        relative index level
// p7     =        code for envelope rise and fall times
// 1 = fast rise/fast fall, 2 = fast rise/slow fall
// 3 = slow rise/fast fall, 4 = slow rise/slow fall
// p8     =        code for index envelope rise time
// 0 = fast, 1 = slow
instr 1999                        // the end
  event_i "e", 0, 27
endin

instr 1
  vamp:k = randi:k(0.003, 5, -1)  // vibrato design
  vstdy:k = oscil1i(0, 0.013, p3, 4)
  vibamp:k = vstdy + vamp + 0.003
  vfrq:k = randi:k(1, 7, -1)
  sfrq:k = oscil1i(0.15, 4.9, p3, 5)
  vibfrq:k = vfrq + sfrq + 1
  vib:k = oscil:k(vibamp, vibfrq, 1)
  basoct:i = octpch(p5)
  ipitch:i = cpspch(p5)
  sinc:k = cpsoct(basoct + vib)
  ampfac:i = (p4 * 0.25) * 0.16   // tremolo design
  rfac:i = ampfac * 0.1
  trnd:k = randi:k(rfac, 4, -1)
  tsamp:k = oscil1i(0.41, ampfac, p3, 4)
  tamp:k = tsamp + trnd + rfac
  vtfrq:k = randi:k(1, 5, -1)
  stfrq:k = oscil1i(0.38, 4, p3, 5)
  tfrq:k = vtfrq + stfrq + 1
  trem:k = oscil:k(tamp, tfrq, 1)
  amp:k = (p4 * 0.25) + trem
  atamp:k = p4 * 0.1              // attack noise
  atramp:k = oscil1i(0, atamp, 0.12, 3)
  atrand:k = randi:k(atramp, ipitch * 0.2, -1)
  knoise:k = oscil:k(atrand, 2000, 1, -1)
  mod1hz:k = sinc                 // main instrument design
  mod2hz:k = sinc * 3
  mod3hz:k = sinc * 4
  i1:i = 7.5 / log(ipitch)
  i2:i = 15 / sqrt(ipitch)
  i3:i = 1.25 / sqrt(ipitch)
  ndx1:i = i1 * p6
  ndx2:i = i2 * p6
  ndx3:i = i3 * p6
  if (p8 == 1) goto step1
  indx1c:k = envlpx:k(ndx1, 0.02, p3, p3 - 0.02, 2, 0.999, 0.01)
  indx2c:k = envlpx:k(ndx2, 0.03, p3, p3 - 0.03, 2, 0.997, 0.01)
  indx3c:k = envlpx:k(ndx3, 0.04, p3, p3 - 0.04, 2, 0.998, 0.01)
  goto step2
step1:
  indx1c = envlpx:k(ndx1, p3 * 0.698, p3, p3 * 0.302, 6, 0.999, 0.01)
  indx2c = envlpx:k(ndx2, p3 * 0.703, p3, p3 * 0.297, 6, 0.996, 0.01)
  indx3c = envlpx:k(ndx3, p3 * 0.695, p3, p3 * 0.305, 6, 0.996, 0.01)
step2:
  index1:k = indx1c * mod1hz
  index2:k = indx2c * mod2hz
  index3:k = indx3c * mod3hz
  mod1:a = oscil:a(index1, mod1hz, 1, -1)
  mod2:a = oscil:a(index2, mod2hz, 1, -1)
  mod3:a = oscil:a(index3, mod3hz, 1, -1)
  carfrq:a = mod1 + mod2 + mod3 + sinc
  astr:a = oscili:a(amp, carfrq, 1, -1)
  asig:a = astr + knoise
  envr:i = 0.17
  envf:i = 0.21
  envfn:i = 2
  if (p7 == 2) igoto set2
  if (p7 == 3) igoto set3
  if (p7 == 4) igoto set4
  igoto set1
set2:
  envf = (p3 - 0.17) * 0.95
  igoto set1
set3:
  envr = (p3 - 0.21) * 0.9
  envfn = 7
  igoto set1
set4:
  envr = p3 * 0.5
  envf = p3 * 0.5
  envfn = 7
set1:
  snd:a = envlpx:a(asig, envr, p3, envf, envfn, 0.998, 0.01)
  sine:a = oscili:a(p4 * 0.6, ipitch, 1)
  sinenv:a = linen:a(sine, p3 * 0.5, p3, p3 * 0.4)
  signal:a = snd + sinenv
  aSig:a = signal * 0.2
  aL:a, aR:a pan2 aSig * 0.9, 0.5

  gDelL += aL * 0.35
  gDelR += aR * 0.35
  gRvbL += aL * 0.12
  gRvbR += aR * 0.12
  outs aL / 4615, aR / 4615
endin

instr Delay
  denorm gDelL, gDelR
  DelL:a = multitap(gDelL, 0.75, 0.95, 0.75 * 3, 0.70, 0.75 * 5, 0.43, 0.75 * 7, 0.15)
  DelR:a = multitap(gDelR, 0.75 * 2, 0.83, 0.75 * 4, 0.57, 0.75 * 6, 0.31, 0.75 * 8, 0.05)
  outs DelL / 4615, DelR / 4615
  clear gDelL, gDelR
endin

instr Reverb
  denorm gRvbL, gRvbR
  aL:a, aR:a reverbsc gRvbL, gRvbR, 0.94, 12000
  outs aL / 4615, aR / 4615
  clear gRvbL, gRvbR
endin
</CsInstruments>
<CsScore>
i 1999 0 27  // stops after 27 seconds
//  FMSTRINGS       Score for FM Strings based on Dodge coded by Molyneux
// p6 = relative index level
// p7 = code for envelope rise and fall times
// 1 = fast rise/fast fall, 2 = fast rise/slow fall
// 3 = slow rise/fast fall, 4 = slow rise/slow fall
// p8 = code for index envelope rise time
// 0 = fast, 1 = slow
// sine
// linear rise
// linear fall
// attack function for vibamp
// attack function for vibamp
// index rise function
// attack function
//  fmstrings            p4      p5       p6      p7      p8
//                       amp     pch      relndx  eg#     ndxeg
i 1 0.00 5.02 7234 8.10 1  2 1
i 1 0.01 5.06 7394 8.11 1  2 1
i 1 0.02 5.04 7791 8.05 1  2 1
i 1 0.04 5.00 7891 8.04 1  2 1
i 1 4.25 5.08 9169 9.01 .5 4 0
i 1 4.26 5.06 8786 8.05 .5 4 0
i 1 4.27 5.04 8786 8.11 .5 4 0
i 1 4.29 5.07 8786 8.02 .5 4 0
i 1 8.52 6.61 7394 8.01 .7 2 1
i 1 8.62 6.39 8063 8.05 .7 2 1
i 1 8.65 6.40 8163 8.10 .7 2 1
i 1 8.69 6.45 9772 9.04 .7 2 1
</CsScore>
</CsoundSynthesizer>
