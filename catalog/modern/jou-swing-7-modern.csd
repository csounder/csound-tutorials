<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// jou-swing-7-modern.csd: Swing with One Percentage
// Jim Hearon. From The Csound Catalog: The Csound Journal. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

gSine@global:i = ftgen(0, 0, 4096, 10, 1)

// global var as percent
gaug@global:i = 1.3
gdim@global:i = 0.7

// global arrays
gipch@global:i[] = fillarray:i(7.05, 8.02, 7.10, 8.00, 7.08, 7.07, 7.08, 7.10, 7.11, 8.02, 8.01, 8.00, 7.10, 7.09, 7.07, 7.09, 7.10, 8.00, 8.01)

gidurs@global:i[] = fillarray:i((0.5 * gdim), (0.5 * gaug), (0.5 * gdim), (0.5 * gaug), (0.5 * gdim), (0.5 * gaug), (0.5 * gdim), (0.5 * gaug), 3.35, (0.5 * gaug), (0.5 * gdim), (0.5 * gaug), (0.5 * gdim), (0.5 * gaug), 1.0, (0.5 * gdim), (0.5 * gaug), 2.0, 2.0)

// gidurs[] fillarray 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 0.35, 0.65, 2.35, 0.65, 0.35, 0.65, 0.35, 0.65, 1.0, 0.35, 0.65, 2.0, 2.0

gkchord@global:k[] = fillarray:k(7.10, 8.02, 8.05, 8.07, 7.08, 8.00, 8.03, 8.05, 7.07, 7.11, 8.02, 8.04, 7.07, 7.11, 8.02, 8.04, 7.10, 8.00, 8.04, 8.07, 7.09, 8.00, 8.03, 8.05, 7.10, 8.02, 8.05, 7.10, 7.09, 8.01, 8.03, 8.05)

i1:i = lenarray:i(gipch)
iscale:i = 0.425                       // tempo scale
cnt:i = 0
istart:i = 0
dur:i = 0
pch:i = 0
until cnt > 18 do                      // until duration of the array
// istart = gistart[icnt%i1]
dur = gidurs[cnt % i1]
pch = gipch[cnt % i1]
schedule 1, istart * iscale, dur * iscale, pch, 100, 0 // melody inst
schedule 2.1, 0.15, 18                 // this one plays inst 2 for the duration of 18 ;harmony inst
istart = istart + dur
cnt += 1
od

// Melody (swing) instrument
instr 1999                             // the end
  event_i "e", 0, 45
endin

instr 1
  frq:i = p4
  kv1:k = line:k(p5, p3, p6)           // filter Q
  // the original plays the opcodes STKMoog and STKWurley; these two lines do without the Synthesis Toolkit
  sig:a = vco2(1.5, cpspch(frq))
  sig = moogladder(sig * linsegr(0, 0.005, 1, 0.3, 0.6, 0.06, 0), cpspch(frq) * (1 + kv1 / 20 * expsegr(1, 0.4, 0.2, 0.06, 0.2)), 0.4)
  sig = sig * 0.1
  outs sig * 0.15, sig * 0.15
endin

// Chords event trigger instrument 3
instr 2
  iscale:i = 0.425                     // tempo scale (match mel inst 1)
  dur:i = 2.0 * iscale
  cnt:k init 0
  i1:i = lenarray:i(gkchord)
  // printf "****array length is: %d\n", 1, i1
  if metro(1 / dur) == 1 then
  event "i", 3, 0, dur, gkchord[cnt], 75, 0, 20
  event "i", 3, 0, dur, gkchord[cnt + 1], 75, 0, 20
  event "i", 3, 0, dur, gkchord[cnt + 2], 75, 0, 20
  event "i", 3, 0, dur, gkchord[cnt + 3], 75, 0, 20
  cnt = (cnt >= i1 - 4 ? 0 : cnt + 4)  // count by 4
  // printk2 kcnt
  endif
endin

// Harmony (chords
instr 3
  frq:i = p4
  kv1:k = line:k(p5, p3, p6)           // (FM) Modulator Index One
  kv3:k = p7
  env:k = expsegr:k(1, 2, 0.1, 0.06, 0.001)
  sig:a = foscil(0.07 * env, cpspch(p4), 1, 1, (0.5 + kv1 / 60) * env, gSine)
  outs sig * 0.15, sig * 0.15
endin
</CsInstruments>
<CsScore>
i 1999 0 45  // stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
