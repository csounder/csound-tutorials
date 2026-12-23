<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2304-modern.csd: Down the Corridor
// Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grevl@global:i = 0.002      // reverb control gain
gisoff@global:i = 0.3       // offset to inverse square for level calc
geps@global:i = 0.02        // splice time
gssnd@global:i = 332        // speed of sound
gear@global:i = 0.1         // distance of ear from center of head
gcard@global:i = 0.5        // amount of 'cardioid' behaviour to apply
gangle@global:i = 3.14 / 2  // angle of mikes (from x axis)
gmxdel@global:i = 1         // max delay on delay line
gmndel@global:i = 0.0001    // min delay (because csound complains at 0)
gfltsc@global:i = 4         // scalar for filter cutoff
gmcosl@global:i = cos(gangle) // left mike angle
gmsinl@global:i = sin(gangle)
gmcosr@global:i = cos(-gangle) // right mike angle
gmsinr@global:i = sin(-gangle)
gpio2@global:i = 1.571
gfeed@global:i = 0.5
glp1@global:i = 1 / 30
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 2500

instr 1                     // clears the reverb input
  grevin@global:a = a(0)
endin

instr 2                     // plays a sound at a fixed place
  ain:a = diskin2:a(p5, 1, p4)
  amp:k = linseg:k(0, p11, p6, p7 - p11, p6, geps, 0, 10, 0)
  ix:i = p8
  iy:i = p9
  iz:i = p10
  // distances
  dsl:i = ix * ix + (iy - gear) * (iy - gear) + iz * iz
  idl:i = sqrt(dsl)
  dsr:i = ix * ix + (iy + gear) * (iy + gear) + iz * iz
  idr:i = sqrt(dsr)
  id:i = (idl + idr) / 2
  // air filtering (averaged)
  filt:a = tone(ain * amp, 88000 / (4 + id * gfltsc))
  // delay
  outl:a = delay(filt, idl / gssnd + gmndel)
  outr:a = delay(filt, idr / gssnd + gmndel)
  outd:a = delay(filt, id / gssnd + gmndel)
  // general reverb input
  grevin = grevin + outd
  // angle of sound to mike
  rlcosl:i = (ix * gmcosl + (iy - gear) * gmsinl) / idl
  rlcosr:i = (ix * gmcosr + (iy + gear) * gmsinr) / idr
  // cardioid response
  icl:i = 1 + gcard * rlcosl
  icr:i = 1 + gcard * rlcosr
  // overall input
  lvll:i = icl / (idl + gisoff)
  lvlr:i = icr / (idr + gisoff)
  outch 1, outl * lvll, 2, outr * lvlr
endin

instr 99                    // late reflections, after a reverb by eric lyon
  del:a = delay(grevin, 0.02)
  irevl:i = grevl * p4
  sigin:a = del * irevl
  junk:a = alpass(sigin, 0.7, 0.044)
  left:a = alpass(junk, 0.3, 0.037)
  del1:k = randi:k(0.01, 1, 0.666)
  del1 = del1 + 0.02
  ddl1:a delayr 0.3
  feed1:a = deltapi(del1)
  feed1 = feed1 + gfeed * left
  delayw left
  // global reverb
  globin:a = (feed1) * 0.2
  tap1:a = comb(globin, 3.3, glp1)
  tap2:a = comb(globin, 3.3, glp2)
  tap3:a = comb(globin, 3.3, glp3)
  globrev:a = alpass(tap1 + tap2 + tap3, 2.6, 0.085)
  globrev = tone(globrev, groll)
  del3:k = randi:k(0.003, 1, 0.888)
  del3 = del3 + 0.05
  ddl3:a delayr 0.2
  gr1:a = deltapi(del3)
  delayw globrev
  arevl:a = gr1 + feed1
  outch 1, arevl, 2, arevl
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     13

// ONLY THE DIRECT SOUNDS
//ins  strt  dur    skip  file       gain    play  x       y      z    splice
i 2    0     0.303  0     "rnz.wav"  0.28    0.2   0.25    1      0    .001
i 2    1.5   0.325  0     "rnz.wav"  2.8     0.2   2       8      0    .001
i 2    3     0.391  0     "rnz.wav"  17.5    0.2   4       30     0    .001

// WITH REFLECTIONS AND REVERBERATION
//ins  strt  dur    skip  file       gain    play  x       y      z    splice
i 2    5.5   0.303  0     "rnz.wav"  0.28    0.2   0.25    1      0    .001
i 2    5.5   0.331  0     "rnz.wav"  -0.224  0.2   -10.25  1      0    .001
i 2    5.5   0.325  0     "rnz.wav"  -0.224  0.2   8.35    1      0    .001
i 2    5.5   0.538  0     "rnz.wav"  -0.224  0.2   0.25    79     0    .001
i 2    5.5   0.334  0     "rnz.wav"  -0.224  0.2   0.25    -11.4  0    .001
i 2    5.5   0.323  0     "rnz.wav"  -0.224  0.2   0.25    1      7.6  .001
i 2    5.5   0.307  0     "rnz.wav"  -0.168  0.2   0.25    1      -2   .001
i 2    5.5   0.357  0     "rnz.wav"  0.1792  0.2   18.85   1      0    .001
i 2    5.5   0.355  0     "rnz.wav"  0.1792  0.2   -18.35  1      0    .001
i 2    7     0.325  0     "rnz.wav"  2.8     0.2   2       8      0    .001
i 2    7     0.343  0     "rnz.wav"  -2.24   0.2   -12     8      0    .001
i 2    7     0.331  0     "rnz.wav"  -2.24   0.2   6.6     8      0    .001
i 2    7     0.517  0     "rnz.wav"  -2.24   0.2   2       72     0    .001
i 2    7     0.356  0     "rnz.wav"  -2.24   0.2   2       -18.4  0    .001
i 2    7     0.334  0     "rnz.wav"  -2.24   0.2   2       8      7.6  .001
i 2    7     0.326  0     "rnz.wav"  -1.68   0.2   2       8      -2   .001
i 2    7     0.367  0     "rnz.wav"  1.792   0.2   20.6    8      0    .001
i 2    7     0.356  0     "rnz.wav"  1.792   0.2   -16.6   8      0    .001
i 2    8.5   0.391  0     "rnz.wav"  17.5    0.2   4       30     0    .001
i 2    8.5   0.400  0     "rnz.wav"  -14     0.2   -14     30     0    .001
i 2    8.5   0.391  0     "rnz.wav"  -14     0.2   4.6     30     0    .001
i 2    8.5   0.451  0     "rnz.wav"  -14     0.2   4       50     0    .001
i 2    8.5   0.422  0     "rnz.wav"  -14     0.2   4       -40.4  0    .001
i 2    8.5   0.394  0     "rnz.wav"  -14     0.2   4       30     7.6  .001
i 2    8.5   0.391  0     "rnz.wav"  -10.5   0.2   4       30     -2   .001
i 2    8.5   0.413  0     "rnz.wav"  11.2    0.2   22.6    30     0    .001
i 2    8.5   0.400  0     "rnz.wav"  11.2    0.2   -14.6   30     0    .001
//ins  strt  dur  level
i 99   5.5   7.5  6
</CsScore>
</CsoundSynthesizer>
