<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// 2305-modern.csd: An Ambisonic Sound Field That Turns
// Richard W. E. Furse. From The Csound Book, CD-ROM chapter 23. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

grevl@global:i = 0.002  // reverb control gain
gisoff@global:i = 0.3   // offset to inverse square for level calc
geps@global:i = 0.02    // splice time
gssnd@global:i = 332    // speed of sound
gmxdel@global:i = 1     // max delay on delay line
gmndel@global:i = 0.0001 // min delay (because csound complains at 0)
gfltsc@global:i = 4     // scalar for filter cutoff
gfeed@global:i = 0.5
glp1@global:i = 1 / 30
glp2@global:i = 1 / 23
glp3@global:i = 1 / 41
groll@global:i = 2500

instr 1                 // clears the reverb input
  grevin@global:a = a(0)
  gaw@global:a = a(0)
  gax@global:a = a(0)
  gay@global:a = a(0)
  gaz@global:a = a(0)
endin

instr 3                 // moves a sound in a straight line
  ain:a = diskin2:a(p5, 1, p4)
  amp:k = linseg:k(0, p14, p6, p7 - p14, p6, geps, 0, 10, 0)
  kx:k = linseg:k(p8, p7, p11, 10, p11)
  ky:k = linseg:k(p9, p7, p12, 10, p12)
  kz:k = linseg:k(p10, p7, p13, 10, p13)
  // distances
  kds:k = kx * kx + ky * ky + kz * kz
  kd:k = sqrt(kds)
  // air filtering
  filt:a = tone(ain * amp, 88000 / (4 + kd * gfltsc))
  // delay
  dummy:a delayr gmxdel
  aout:a = deltapi(kd / gssnd + gmndel)
  delayw filt
  // general reverb input
  grevin = grevin + aout
  // ambisonic formulae:
  scalr:k = kds + gisoff
  lvlw:k = 1 / (kd + gisoff)
  lvlx:k = kx / scalr
  lvly:k = ky / scalr
  lvlz:k = kz / scalr
  gaw = gaw + aout * lvlw
  gax = gax + aout * lvlx
  gay = gay + aout * lvly
  gaz = gaz + aout * lvlz
endin

instr 4                 // moves a sound around an axis
  ain:a = diskin2:a(p5, 1, p4)
  amp:k = linseg:k(0, p18, p6, p7 - p18, p6, geps, 0, 10, 0)
  time:k = linseg:k(0, p3, p3)
  // if c=<p8,p9,p10>, o=<p11,p12,p13>, a = <p14,p15,p16>, p = p17 then
  // <x,y,z> = c + (o.a)a + cos(pt)*(a*o)*a + sin(pt)*(a*o)
  // first find a*o:
  aox:i = p15 * p13 - p16 * p12
  aoy:i = p16 * p11 - p14 * p13
  aoz:i = p14 * p12 - p15 * p11
  // (A*O)*A:
  aoax:i = aoy * p16 - aoz * p15
  aoay:i = aoz * p14 - aox * p16
  aoaz:i = aox * p15 - aoy * p14
  // (O.A)A:
  ioa:i = p11 * p14 + p12 * p15 + p13 * p16
  oaax:i = ioa * p14
  oaay:i = ioa * p15
  oaaz:i = ioa * p16
  // cos and sin:
  kca:k = cos(p17 * time)
  ksa:k = sin(p17 * time)
  // the coordinates:
  kx:k = p8 + oaax + kca * aoax + ksa * aox
  ky:k = p9 + oaay + kca * aoay + ksa * aoy
  kz:k = p10 + oaaz + kca * aoaz + ksa * aoz
  // distances
  kds:k = kx * kx + ky * ky + kz * kz
  kd:k = sqrt(kds)
  // air filtering
  filt:a = tone(ain * amp, 88000 / (4 + kd * gfltsc))
  // delay
  dummy:a delayr gmxdel
  aout:a = deltapi(kd / gssnd + gmndel)
  delayw filt
  // general reverb input
  grevin = grevin + aout
  // ambisonic formulae:
  scalr:k = kds + gisoff
  lvlw:k = 1 / (kd + gisoff)
  lvlx:k = kx / scalr
  lvly:k = ky / scalr
  lvlz:k = kz / scalr
  gaw = gaw + aout * lvlw
  gax = gax + aout * lvlx
  gay = gay + aout * lvly
  gaz = gaz + aout * lvlz
endin

instr 99                // late reflections, after a reverb by eric lyon
  // reverb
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
  gaw = gaw + arevl
  // rotate the whole sound field counterclockwise
  angle:k = line:k(0, p3, p5 * 6.2832)
  abx:a = gax * cos(angle) - gay * sin(angle)
  aby:a = gax * sin(angle) + gay * cos(angle)
  // for four speakers at the corners of a square:
  // front left gaw+abx+aby, back left gaw-abx+aby, back right gaw-abx-aby, front right gaw+abx-aby
  // here, a simple decoding for two
  outch 1, gaw + aby, 2, gaw - aby
endin
</CsInstruments>
<CsScore>
//ins  strt  dur
i 1    0     21

// FROM LEFT TO RIGHT, AND THEN AT THE LEFT
//ins  strt  dur    skip  file        gain  play  x1  y1  z1  x2  y2  z2  splice
i 3    0     2.120  0     "plux.wav"  2.1   2     6   3   0   6   -3  0   .001
i 3    2.5   2.118  0     "plux.wav"  2.1   2     0   6   0   0   6   0   .001

// A SOUND IN FRONT. NOW THE SOUND FIELD TURNS TWICE
//ins  strt  dur    skip  file        gain  play  x1  y1  z1  x2  y2  z2  splice
i 3    5     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    7     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    9     2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
i 3    11    2.118  0     "plux.wav"  2.1   2     6   0   0   6   0   0   .001
//ins  strt  dur  level  turns
i 99   0     4.9  3      0
i 99   5     9    3      2
</CsScore>
</CsoundSynthesizer>
