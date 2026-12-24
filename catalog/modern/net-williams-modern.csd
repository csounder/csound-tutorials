<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// net-williams-modern.csd: Six Classic Instruments
// E. W. Williams. From The Csound Catalog: Internet Collections. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// function tables
Tab11@global:i = ftgen(11, 0, 513, 7, 0, 64, 1, 64, .4, 384, .2)
Tab14@global:i = ftgen(14, 0, 513, 7, 0, 64, 1, 448, .5)
Tab15@global:i = ftgen(15, 0, 513, 7, 0, 16, 1, 128, .3, 368, .8)

// two synthetic FM instruments

// FM-sitar
// [coded by e.w.williams]
// f11 0 513 7  0 64 1 64 .4 384 .2
// f2 0 513 10 1
// f13 0 513 7  0 64 .8 128 1 320 .5
// f14 0 513 7  0 64 1 448 .5
// f15 0 513 7  0 16 1 128 .3 368 .8
instr 1
  icps:i = cpspch(p4)                 // p4 = PCH
  ioct:i = octpch(p4)
  amp:i = ampdb(p5)                   // P5 = DB
  lft:i = sqrt(p6)                    // p6 = panner
  rght:i = sqrt(1 - p6)
  ris:i = 0.02
  snf:i = 2
  a3f:i = 13                          // envlpx rise functions...
  a1f:i = 11
  a5f:i = 15
  a4f:i = 14
  dur:i = (p3 - 0.025) / 4
  // parallel mod/car
  prt:k = linseg:k(0, 0.005, 0.2, 0.005, 0.07, 0.0025, 0.06, 0.0025, -0.04, 0.005, -0.02, 0.005, -0.01, dur, 0.015, dur, 0.0035, dur, -0.01, dur, 0)
  koct:k = prt + ioct
  kcps:k = cpsoct(koct)
  dtn1:k = cpsoct(koct * 0.04)
  dtn2:k = cpsoct(koct * 0.07)
  k5:k = envlpx:k(amp, ris, p3, p3 * 0.25, a5f, 0.9, 0.01)
  a5:a = oscili:a(k5, kcps, snf)
  a6:a = oscili:a(0.71 * amp, kcps * 11, snf)
  cps4:a = a5 + a6 + kcps - dtn2
  k4:k = envlpx:k(amp, ris, p3, p3 * 0.25, a4f, 0.01, 0.01)
  a4:a = oscili:a(k4, cps4, snf)
  // stacked mod/car
  k3:k = envlpx:k(0.75 * amp, ris, p3, p3 * 0.25, a3f, 0.9, 0.01)
  a3:a = oscili:a(k3, kcps * 1.15, snf)
  cps2:a = a3 + kcps + dtn1
  a2:a = oscili:a(1, cps2, snf)
  cps1:a = a2 + kcps + dtn1
  k1:k = envlpx:k(0.75 * amp, ris, p3, p3 * 0.25, a1f, 0.01, 0.01)
  a1:a = oscili:a(k1, cps1, snf)
  // mix/out
  sig:a = (a1 + a4) / 2
  galt@global:a = sig * lft
  gart@global:a = sig * rght
  outs galt / 32768, gart / 32768
endin

// morril FM-trumpet
// [coded by e.w.williams]
// f02 0 513 10 1
// f12 0 513 8  0 128 .6 192 1 144 .4 32 .3 16 0
// f13 0 513 6  0 32 .9 32 1 456 .9
instr 2
  dur:i = p3
  oct:i = octpch(p4)
  amp:i = ampdb(p5)
  lft:i = sqrt(p6)
  rght:i = sqrt(1 - p6)
  vbfn:i = 12
  prtf:i = 13
  snf:i = 2
  car1:i = cpspch(p4)                 // <========== oct!!!!!!!
  car2:i = int((1500 / car1) + 0.5) * car1 // keeps formant peak at 1500HZ
  mod:i = car1
  imax:i = 2.66                       // imax = ca. 1 give flute snd.
  ratid:i = 0.6766917
  atk3:i = 0.03
  atk4:i = 0.03
  atk5:i = 0.03
  dec3:i = 0.15
  dec4:i = 0.01
  dec5:i = 0.3
  rndev:i = 0.007
  frnd:i = 125
  vbw:i = 0.007
  vbrt:i = 4                          // originally 7
  prtdv:i = 0.03
  // vibrato
  k1:k = oscili:k(vbw, 1 / dur, vbfn)
  k2:k = oscili:k(k1, vbrt, snf)
  k2 = k2 + 1
  // rand vari.
  k3:k = randi:k(rndev, frnd, -1)
  k3 = k3 + 1
  // portamento
  k4:k = oscili:k(prtdv, 1 / p3, prtf)
  k4 = k4 + 1
  // combine
  k5:k = k2 * k3 * k4
  // play
  k6:k = linseg:k(0, atk4, 1, atk4, 0.6, (dur - atk4 - atk4 - dec4) / 2, 0.8, (dur - atk4 - atk4 - dec4) / 2, 0.5, dec4, 0)
  k6 = k6 * imax * mod
  a1:a = oscili:a(k6, mod * k5, snf)
  a2:a = (a1 * ratid) + (car2 * k5)
  a3:a = a1 + (car1 * k5)
  // CARRIER1
  k7:k = linseg:k(0, atk3, 1, atk3, 0.6, (dur - atk3 - atk3 - dec3) / 2, 0.8, (dur - atk3 - atk3 - dec3) / 2, 0.5, dec3, 0)
  k7 = k7 * amp
  a4:a = oscili:a(k7, a3, snf)
  // CARRIER2
  k8:k = linseg:k(0, atk5, 1, atk5, 0.6, (dur - atk5 - atk5 - dec5) / 2, 0.8, (dur - atk5 - atk5 - dec5) / 2, 0.5, dec5, 0)
  k8 = k8 * amp * 0.2
  a5:a = oscili:a(k8, a2, snf)
  sig:a = a4 + a5
  galt = sig * lft
  gart = sig * rght
  outs galt / 32768, gart / 32768
endin

// two discrete-summation-formula instruments

// dsf brass
// [coded by e.w.wiliams after moorer]
// in both dsf instruments, the index envelope
// effectively controls the amplitude.  see moorer's
// article in cmj for more info.
// f1  0   513 11  1
// f2  0   513 10  1
// sample amp envelopes:
// f3 0 512 7  0 50 .4 100 .9 50 1 20 1 42 .85 50 .5 100 .2 100 0       ; slow rise
// f4 0 513 7 0 64 1 32 1 32 .65 21 .75 85 .75 22 .65  171 .50  85 0    ; ADSR
instr 3
  cps:i = cpspch(p4)                  // p4 = PCH
  iamp:i = ampdb(p5)                  // P5 = DB
  ampf:i = p6                         // p6 = amp env fn.
  ipan:i = p7                         // p7 = panner
  amx:i = 0.78                        // max index iamx<=.78
  csf:i = 1
  snf:i = 2
  kamp:k = oscili:k(iamp, 1 / p3, ampf) // amp env
  k1:k = oscili:k(amx, 1 / p3, ampf)  // index env
  ksq:k = k1 * k1
  kmp:k = -2 * k1
  k2:k = 1 + ksq
  a2:a = oscili:a(kmp, cps, csf)
  a3:a = a2 + k2
  k3:k = sqrt((1 - ksq) / (1 + ksq))  // amp norm. func.
  a1:a = oscili:a(k3, cps, snf)
  a3 = a1 / a3
  sig:a = kamp * a3
  alt:a = sig * sqrt(ipan)
  art:a = sig * sqrt(1 - ipan)
  outs alt / 32768, art / 32768
endin

// discrete-summation-formula instrument
// with a reedy timbre
// [coded by e.w.williams after moorer]
// f1  0   513 11  1
// f2  0   513 10  1
// f3 0 512 7  0 50 .4 100 .9 50 1 20 1 42 .85 50 .5 100 .2 100 0       ; slow rise
instr 4                               // p4=PCH
  ifc:i = cpspch(p4)                  // P5=DB
  ifm:i = ifc * 3                     // p6=envelope
  amp:i = ampdb(p5) * 0.27            // p7=max index (p8 < .65)
  ipan:i = p8                         // p8=panner
  amx:i = p7
  envf:i = p6
  k1:k = oscili:k(amx, 1 / p3, envf)
  ksq:k = k1 * k1
  kmp:k = -2 * k1
  k2:k = 1 + ksq
  a2:a = oscili:a(kmp, ifm, 1)
  a3:a = a2 + k2
  k3:k = sqrt((1 - ksq) / (1 + ksq))  // amp norm. func.
  a1:a = oscili:a(k3, ifc, 2)
  a3 = a1 / a3
  k4:k = oscili:k(amp, 1 / p3, envf)
  sig:a = k4 * a3
  alt:a = sig * sqrt(ipan)
  art:a = sig * sqrt(1 - ipan)
  outs alt / 32768, art / 32768
endin

// wave-shaped, ring-modulated "wood-drum"
// after dodge (computer music, p.145)
// [coded by e.w.williams]
// f02 0 513 10 1
// f12 0 513 7 0 13 .6 23 .9 25 1 17 .9 34 .5 64 .2 84 .1 84 .05 168 0  ; amp env
// f13 0 513 3 -1 1 1 .841 -.707 -.595 .5 .42 -.354 -.297 .25 .210      ; shaper
instr 5
  dur:i = p3                          // p4 = PCH
  amp:i = ampdb(p5)                   // P5 = DB
  cps:i = cpspch(p4) * 2              // p6 = panner
  lft:i = sqrt(p6)
  rght:i = sqrt(1 - p6)
  snf:i = 2
  ampf:i = 12
  tblf:i = 13
  k1:k = oscili:k(amp, 1 / dur, ampf)
  a1:a = oscili:a(k1, cps, snf)
  k2:k = linseg:k(255, 0.04, 0, 0.16, 0) // distortion env
  a2:a = oscili:a(k2, cps * 0.7071, snf)
  a3:a = a2 + 256
  a4:a = tablei:a(a3, tblf)
  sig:a = a4 * a1
  galt = sig * lft
  gart = sig * rght
  outs galt / 32768, gart / 32768
endin

// risset "electric piano" (#301 from catalog...)
// [coded by e.w.williams]
// simulates an out-of-tune piano, more or less.  nice,
// especially in lower register.
// f1 0 513 10 .158 .316 1 1 .282 .112 .063 .079 .126 .071         ; 10 hrm
// f2 0 513 10 1 .282 .089 .1 .071 .089 .05                        ; 7 hrm: short/high
// f3 0 513 7 1 190 .4 210 .2 112 0                                ; short amp env
// f4 0 513 5 1 512 .015625                                        ; long amp env
instr 6
  cps:i = cpspch(p4)                  // p4 = PCH
  amp:i = ampdb(p5) / 2.8             // P5 = DB
  ipan:i = p6                         // p6 = panning fac
  if (cps > 249 && p3 < 0.2) goto highshort
  if (cps > 249 && p3 > 0.19) goto highlong
  if (cps < 250 && p3 > 0.19) goto lowlong
lowshort:
  ifn:i = 1
  k1:k = oscili:k(amp, 1 / p3, 3)
  cps1:i = cpsoct(octpch(p4) * 1.001)
  cps2:i = cpsoct(octpch(p4) * 0.999)
  goto play
highshort:
  ifn = 2
  k1 = oscili:k(amp, 1 / p3, 3)
  cps1 = cpsoct(octpch(p4) * 1.0002)
  cps2 = cpsoct(octpch(p4) * 0.9998)
  goto play
lowlong:
  ifn = 1
  k1 = oscili:k(amp, 1 / p3, 4)
  cps1 = cpsoct(octpch(p4) * 1.001)
  cps2 = cpsoct(octpch(p4) * 0.999)
  goto play
highlong:
  ifn = 2
  k1 = oscili:k(amp, 1 / p3, 4)
  cps1 = cpsoct(octpch(p4) * 1.0002)
  cps2 = cpsoct(octpch(p4) * 0.9998)
play:
  a1:a = oscili:a(k1, cps, 1)
  a2:a = oscili:a(k1, cps1, 1)
  a3:a = oscili:a(k1, cps2, 1)
  sig:a = a1 + a2 + a3
  outs (sig * sqrt(ipan)) / 32768, (sig * sqrt(1 - ipan)) / 32768
endin
</CsInstruments>
<CsScore>
// TWO SYNTHETIC FM INSTRUMENTS

// FM-SITAR, INSTR #3
f 2 0 513 10 1
f 13 0 513 7 0 64 .8 128 1 320 .5

i 1 0     4 6.02 84 .5
i . .666  . 6.09
i . 1.333 . 7.04
i . 2     . 7.1
i . 1     . 7.09
i . 3     . 8.04
i . 3.1   . 8.09
i . 3.2   . 8.1
i . 3.3   . 9.04
s

// MORRIL FM-TRUMPET
f 2 0 513 10 1
f 12 0 513 8 0 128 .6 192 1 144 .4 32 .3 16 0
f 13 0 513 6 0 32 .9 32 1 456 .9

t 0 180
i 2 0 1 9.05 78 .5
i . + 2 9.07 84
i . . 1 9.05 78
i . . 2 9.03 84
i . . 1 9.02 78
i . . 1 9.03 84
i . . 3 9    <
i . . 1 9    78
i . . 1 9.02 <
i . . 2 9.03 84
i . . 1 9.05 78
i . . 2 9.07 84
i . . 1 9.05 78
i . . 4 9.02 84
f 0 25
s

// Two discrete-summation-formula instruments

// BRASSY DSF INSTRUMENT
f 1 0 513 11 1
f 2 0 513 10 1
// SAMPLE AMP ENVELOPES:
f 3 0 512 7 0 50 .4 100 .9 50 1 20 1 42 .85 50 .5 100 .2 100 0  // SLOW RISE
f 4 0 513 7 0 64 1 32 1 32 .65 21 .75 85 .75 22 .65 171 .50 85 0  // ADSR

i 3 0 1    8    78 4 .5
i . + 2    8.11 84
i . . 1    7.1  78
i . . .666 8.05 72
i . . .    7.06 <
i . . .    6.07
i . . 2    7.02 84
f 0 11
s

// REEDY DSF INSTRUMENT

i 4 0 1    8    78 3 .6 .5
i . + 2    8.11 84
i . . 1    7.1  78
i . . .666 8.05 72
i . . .    7.06 <
i . . .    6.07
i . . 2    7.02 84
f 0 11
s

// WAVE-SHAPED, RING-MODULATED "WOOD-DRUM"
f 2 0 513 10 1
f 12 0 513 7 0 13 .6 23 .9 25 1 17 .9 34 .5 64 .2 84 .1 84 .05 168 0  // AMP ENV
f 13 0 513 3 -1 1 1 .841 -.707 -.595 .5 .42 -.354 -.297 .25 .210  // SHAPER

t 0 120
i 5 0     .3 10    78 .5
i . 1     .  10.11 84
i . 3     .  9.1   78
i . 4     .  10.05 72
i . 4.666 .  9.06  <
i . 5.333 .  8.07
i . 6.    .  9.02  84
f 0 8

s
// Risset "electric piano" (#301 from catalog...)
f 1 0 513 10 .158 .316 1 1 .282 .112 .063 .079 .126 .071  // 10 HRM
f 2 0 513 10 1 .282 .089 .1 .071 .089 .05  // 7 HRM: SHORT/HIGH
f 3 0 513 7 1 190 .4 210 .2 112 0  // SHORT AMP ENV
f 4 0 513 5 1 512 .015625  // LONG AMP ENV

i 6 0     1     8    78 .5
i . +     2     8.11 84
i . .     1     7.1  78
i . 5     .666  8.05 72
i . 5.666 4     7.06 <
i . 6.333 3.333 6.07
i . 7     2.666 7.02 84
f 0 12
e
</CsScore>
</CsoundSynthesizer>
