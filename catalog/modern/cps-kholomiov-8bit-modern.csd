<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// cps-kholomiov-8bit-modern.csd: 8-Bit Happy Tune
// Anton Kholomiov. From The Csound Catalog: Compositions in Csound. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// sr = 44100
// ksmps = 64
girgfree_vco =         103
ir11      =         girgfree_vco
ir13      vco2init  8, ir11
girgfree_vco =         ir13
giPort    init      1
          opcode    FreePort, i, 0
          xout      giPort
giPort    =         giPort + 1
          endop

// ; 12db/oct low-pass filter based on Korg 35 module
// ; (found in MS-10 and MS-20).
// ; Based on code by Will Pirkle, presented in:
// ; http://www.willpirkle.com/Downloads/AN-5Korg35_V3.pdf
// ; [ARGS]
// ; ain - audio input
// ; acutoff - frequency of cutoff
// ; kQ - filter Q [1, 10.0] (k35-lpf will clamp to boundaries)
// ; knonlinear - use non-linear processing
// ; ksaturation - saturation for tanh distortion
          opcode    k35_lpf, a, aKKKK

ain, kcutoff, kQ, knonlinear, ksaturation xin

kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0

kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
klpf2_beta init      -1
khpf1_beta init      -1

kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)
kcf       =         kcutoff

          if (klastcut != kcf) then
// pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.1415927 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)

          endif

          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif

          if ((klastcut != kcf) || (klastQ != kQ)) then
klpf2_beta =         (kK - (kK * kG)) / (1.0 + kg)
khpf1_beta =         -1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif

klastcut  =         kcf
klastQ    =         kQ

          while (kindx < ksmps) do
ksig      =         ain[kindx]

// ; lpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1

ku        =         kalpha * (klp1 + kS35)

          if (knonlinear == 1) then
ku        =         tanh(ku * ksaturation)
          endif

// ; lpf2
kv2       =         (ku - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
ky        =         kK * klp2

// ; hpf1
kv3       =         (ky - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3
khp1      =         ky - klp3

kS35      =         (klpf2_beta * kz2) + (khpf1_beta * kz3)

kout      =         (kK > 0) ? (ky / kK) : ky

aout[kindx] =         kout

kindx     +=        1
          od

          xout      aout

          endop

          opcode    k35_lpf, a, aaKKK

ain, acutoff, kQ, knonlinear, ksaturation xin

kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0

kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
klpf2_beta init      -1
khpf1_beta init      -1

kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)

          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif

klastQ    =         kQ

          while (kindx < ksmps) do
kcf       =         acutoff[kindx]
ksig      =         ain[kindx]

          if (klastcut != kcf) then
// pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.1415927 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)

          endif

          if ((klastcut != kcf) || (klastQ != kQ)) then
klpf2_beta =         (kK - (kK * kG)) / (1.0 + kg)
khpf1_beta =         -1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif

// ; lpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1

ku        =         kalpha * (klp1 + kS35)

          if (knonlinear == 1) then
ku        =         tanh(ku * ksaturation)
          endif

// ; lpf2
kv2       =         (ku - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
ky        =         kK * klp2

// ; hpf1
kv3       =         (ky - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3
khp1      =         ky - klp3

kS35      =         (klpf2_beta * kz2) + (khpf1_beta * kz3)

kout      =         (kK > 0) ? (ky / kK) : ky

aout[kindx] =         kout

klastcut  =         kcf
kindx     +=        1
          od

          xout      aout

          endop

// ; 6db/oct high-pass filter based on Korg 35 module
// ; (found in MS-10 and MS-20).
// ; Based on code by Will Pirkle, presented in:
// ; http://www.willpirkle.com/Downloads/AN-7Korg35HPF_V2.pdf
// ; [ARGS]
// ; ain - audio input
// ; acutoff - frequency of cutoff
// ; kQ - filter Q [1, 10.0] (k35_hpf will clamp to boundaries)
// ; knonlinear - use non-linear processing
// ; ksaturation - saturation for tanh distortion

          opcode    k35_hpf, a, aKKKK

ain, kcutoff, kQ, knonlinear, ksaturation xin

kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0

kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
khpf2_beta init      -1
klpf1_beta init      -1

kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)
kcf       =         kcutoff

          if (klastcut != kcf) then
// pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.1415927 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)

          endif

          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif

          if ((klastcut != kcf) || (klastQ != kQ)) then
khpf2_beta =         -kG / (1.0 + kg)
klpf1_beta =         1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif

klastcut  =         kcf
klastQ    =         kQ

          while (kindx < ksmps) do
ksig      =         ain[kindx]

// ; hpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1
ky1       =         ksig - klp1

ku        =         kalpha * (ky1 + kS35)
ky        =         kK * ku

          if (knonlinear == 1) then
ky        =         tanh(ky * ksaturation)
          endif

// ; hpf2
kv2       =         (ky - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
khp2      =         ky - klp2

// ; lpf1
kv3       =         (khp2 - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3

kS35      =         (khpf2_beta * kz2) + (klpf1_beta * kz3)

kout      =         (kK > 0) ? (ky / kK) : ky

aout[kindx] =         kout

kindx     +=        1
          od

          xout      aout

          endop

          opcode    k35_hpf, a, aaKKK

ain, acutoff, kQ, knonlinear, ksaturation xin

kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0

kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
khpf2_beta init      -1
klpf1_beta init      -1

kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)

          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif

klastQ    =         kQ

          while (kindx < ksmps) do
kcf       =         acutoff[kindx]
ksig      =         ain[kindx]

          if (klastcut != kcf) then
// pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.1415927 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)

          endif

          if ((klastcut != kcf) || (klastQ != kQ)) then
khpf2_beta =         -kG / (1.0 + kg)
klpf1_beta =         1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif

// ; hpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1
ky1       =         ksig - klp1

ku        =         kalpha * (ky1 + kS35)
ky        =         kK * ku

          if (knonlinear == 1) then
ky        =         tanh(ky * ksaturation)
          endif

// ; hpf2
kv2       =         (ky - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
khp2      =         ky - klp2

// ; lpf1
kv3       =         (khp2 - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3

kS35      =         (khpf2_beta * kz2) + (klpf1_beta * kz3)

kout      =         (kK > 0) ? (ky / kK) : ky

aout[kindx] =         kout

klastcut  =         kcf
kindx     +=        1
          od

          xout      aout

          endop

          instr     26

          endin

          instr     25
          event_i   "i", 24, 604800.0, 1.0e-2
          endin

          instr     24
ir1       =         23
ir2       =         0.0
          turnoff2  ir1, ir2, ir2
ir5       =         22
          turnoff2  ir5, ir2, ir2
ir8       =         21
          turnoff2  ir8, ir2, ir2
ir11      =         20
          turnoff2  ir11, ir2, ir2
ir14      =         19
          turnoff2  ir14, ir2, ir2
ir17      =         18
          turnoff2  ir17, ir2, ir2
          exitnow
          endin

          instr     23
arl0      init      0.0
arl1      init      0.0
ar0       subinstr  19
ar1       =         (1.2 * ar0)
ar0       subinstr  20
ar2       =         (1.0 * ar0)
ar0       =         (ar1 + ar2)
ar1       subinstr  21
ar2       =         (1.2 * ar1)
ar1       =         (ar0 + ar2)
ir16      =         1.0
ar0       upsamp    k(ir16)
ir17      =         0.1
ar2       oscil3    ir16, ir17, 2
ar3       =         (0.5 * ar2)
ar2       =         (0.5 + ar3)
ar3       =         (0.5 * ar2)
ar4       =         (0.3 + ar3)
ar3       subinstr  22
ar5       =         (ar4 * ar3)
ar3       =         (ar1 + ar5)
ar1       =         (ar3 / 4.0)
ar3       =         (1250.0 * ar2)
ar2       =         (1200.0 + ar3)
ir30      =         0.25
kr0       oscil3    ir16, ir30, 2
kr1       =         (0.5 * kr0)
kr0       =         (0.5 + kr1)
kr1       =         (0.15 * kr0)
kr0       =         (0.1 + kr1)
kr1       =         (kr0 * 10.0)
ir37      =         0.75
ar3       k35_lpf   ar1, ar2, kr1, ir16, ir37
ar1       =         (0.35 * ar3)
ar2       =         (0.8 * ar1)
ir41      =         0.6
ir42      =         12000.0
ar3, ar4  reverbsc  ar1, ar1, ir41, ir42
ar5       =         (ar1 + ar3)
ar3       =         (0.2 * ar5)
ar5       =         (ar2 + ar3)
ir48      =         0.0
ir49      =         90.0
ir50      =         100.0
ar3       compress  ar5, ar0, ir48, ir49, ir49, ir50, ir48, ir48, 0.0
ar5       =         (ar3 * 0.8)
arl0      =         ar5
ar3       =         (ar1 + ar4)
ar1       =         (0.2 * ar3)
ar3       =         (ar2 + ar1)
ar1       compress  ar3, ar0, ir48, ir49, ir49, ir50, ir48, ir48, 0.0
ar0       =         (ar1 * 0.8)
arl1      =         ar0
ar0       =         arl0
ar1       =         arl1
          outs      ar0*3, ar1*3
          endin

          instr     22
krl0      init      10.0
ir3       FreePort
krl1      init      0.0
ir7       =         6.0
kr0       metro     ir7
          if (kr0 == 1.0) then
kr0       =         krl1
krl0      =         2.0
ir15      =         18
ir16      =         0.0
ir17      =         6.25e-2
kr1       =         krl1
kr2       =         (kr1 % 16.0)
kr1       =         krl1
kr3       =         (kr1 % 16.0)
kr1       =         krl1
kr4       =         (kr1 % 16.0)
kr1       =         krl1
kr5       =         (kr1 % 16.0)
kr1       =         krl1
kr6       =         (kr1 % 16.0)
kr1       =         krl1
kr7       =         (kr1 % 16.0)
kr1       =         krl1
kr8       =         (kr1 % 16.0)
kr1       =         krl1
kr9       =         (kr1 % 16.0)
kr1       =         krl1
kr10      =         (kr1 % 16.0)
kr1       =         krl1
kr11      =         (kr1 % 16.0)
kr1       =         krl1
kr12      =         (kr1 % 16.0)
kr1       =         krl1
kr13      =         (kr1 % 16.0)
kr1       =         krl1
kr14      =         (kr1 % 16.0)
kr1       =         krl1
kr15      =         (kr1 % 16.0)
kr1       =         krl1
kr16      =         (kr1 % 16.0)
kr1       =         krl1
kr17      =         (kr1 % 16.0)
          if (15.0 == kr17) then
kr1       =         0.0
          else
kr1       =         1.0
          endif
          if (14.0 == kr16) then
kr17      =         0.0
          else
kr17      =         kr1
          endif
          if (13.0 == kr15) then
kr1       =         0.0
          else
kr1       =         kr17
          endif
          if (12.0 == kr14) then
kr15      =         0.0
          else
kr15      =         kr1
          endif
          if (11.0 == kr13) then
kr1       =         0.0
          else
kr1       =         kr15
          endif
          if (10.0 == kr12) then
kr13      =         0.0
          else
kr13      =         kr1
          endif
          if (9.0 == kr11) then
kr1       =         0.0
          else
kr1       =         kr13
          endif
          if (8.0 == kr10) then
kr11      =         0.0
          else
kr11      =         kr1
          endif
          if (7.0 == kr9) then
kr1       =         0.0
          else
kr1       =         kr11
          endif
          if (6.0 == kr8) then
kr9       =         1.5
          else
kr9       =         kr1
          endif
          if (5.0 == kr7) then
kr1       =         1.25
          else
kr1       =         kr9
          endif
          if (4.0 == kr6) then
kr7       =         2.0
          else
kr7       =         kr1
          endif
          if (3.0 == kr5) then
kr1       =         0.0
          else
kr1       =         kr7
          endif
          if (2.0 == kr4) then
kr5       =         1.5
          else
kr5       =         kr1
          endif
          if (1.0 == kr3) then
kr1       =         1.25
          else
kr1       =         kr5
          endif
          if (0.0 == kr2) then
kr3       =         1.0
          else
kr3       =         kr1
          endif
ir66      =         7.07
kr1       =         cpspch(ir66)
kr2       =         (kr1 * 4.0)
kr1       =         (kr3 * kr2)
          event     "i", ir15, ir16, ir17, kr1, ir3
kr1       =         krl1
kr2       =         (kr1 + 1.0)
krl1      =         kr2
          endif
S78       sprintf   "p1_%d", ir3
ar0       chnget    S78
          chnclear  S78
arl2      init      0.0
arl2      =         ar0
ar0       =         arl2
          outall    ar0*3
kr1       =         krl0
S93       sprintf   "alive_%d", ir3
          chnset    kr1, S93
          endin

          instr     21
krl0      init      10.0
ir3       FreePort
krl1      init      0.0
ir7       =         3.0
kr0       metro     ir7
          if (kr0 == 1.0) then
kr0       =         krl1
krl0      =         2.0
ir15      =         18
ir16      =         0.0
ir17      =         6.25e-2
kr1       =         krl1
kr2       =         (kr1 % 112.0)
kr1       =         krl1
kr3       =         (kr1 % 112.0)
kr1       =         krl1
kr4       =         (kr1 % 112.0)
kr1       =         krl1
kr5       =         (kr1 % 112.0)
kr1       =         krl1
kr6       =         (kr1 % 112.0)
kr1       =         krl1
kr7       =         (kr1 % 112.0)
kr1       =         krl1
kr8       =         (kr1 % 112.0)
kr1       =         krl1
kr9       =         (kr1 % 112.0)
kr1       =         krl1
kr10      =         (kr1 % 112.0)
kr1       =         krl1
kr11      =         (kr1 % 112.0)
kr1       =         krl1
kr12      =         (kr1 % 112.0)
kr1       =         krl1
kr13      =         (kr1 % 112.0)
kr1       =         krl1
kr14      =         (kr1 % 112.0)
kr1       =         krl1
kr15      =         (kr1 % 112.0)
kr1       =         krl1
kr16      =         (kr1 % 112.0)
kr1       =         krl1
kr17      =         (kr1 % 112.0)
kr1       =         krl1
kr18      =         (kr1 % 112.0)
kr1       =         krl1
kr19      =         (kr1 % 112.0)
kr1       =         krl1
kr20      =         (kr1 % 112.0)
kr1       =         krl1
kr21      =         (kr1 % 112.0)
kr1       =         krl1
kr22      =         (kr1 % 112.0)
kr1       =         krl1
kr23      =         (kr1 % 112.0)
kr1       =         krl1
kr24      =         (kr1 % 112.0)
kr1       =         krl1
kr25      =         (kr1 % 112.0)
kr1       =         krl1
kr26      =         (kr1 % 112.0)
kr1       =         krl1
kr27      =         (kr1 % 112.0)
kr1       =         krl1
kr28      =         (kr1 % 112.0)
kr1       =         krl1
kr29      =         (kr1 % 112.0)
kr1       =         krl1
kr30      =         (kr1 % 112.0)
kr1       =         krl1
kr31      =         (kr1 % 112.0)
kr1       =         krl1
kr32      =         (kr1 % 112.0)
kr1       =         krl1
kr33      =         (kr1 % 112.0)
kr1       =         krl1
kr34      =         (kr1 % 112.0)
kr1       =         krl1
kr35      =         (kr1 % 112.0)
kr1       =         krl1
kr36      =         (kr1 % 112.0)
kr1       =         krl1
kr37      =         (kr1 % 112.0)
kr1       =         krl1
kr38      =         (kr1 % 112.0)
kr1       =         krl1
kr39      =         (kr1 % 112.0)
kr1       =         krl1
kr40      =         (kr1 % 112.0)
kr1       =         krl1
kr41      =         (kr1 % 112.0)
kr1       =         krl1
kr42      =         (kr1 % 112.0)
kr1       =         krl1
kr43      =         (kr1 % 112.0)
kr1       =         krl1
kr44      =         (kr1 % 112.0)
kr1       =         krl1
kr45      =         (kr1 % 112.0)
kr1       =         krl1
kr46      =         (kr1 % 112.0)
kr1       =         krl1
kr47      =         (kr1 % 112.0)
kr1       =         krl1
kr48      =         (kr1 % 112.0)
kr1       =         krl1
kr49      =         (kr1 % 112.0)
kr1       =         krl1
kr50      =         (kr1 % 112.0)
kr1       =         krl1
kr51      =         (kr1 % 112.0)
kr1       =         krl1
kr52      =         (kr1 % 112.0)
kr1       =         krl1
kr53      =         (kr1 % 112.0)
kr1       =         krl1
kr54      =         (kr1 % 112.0)
kr1       =         krl1
kr55      =         (kr1 % 112.0)
kr1       =         krl1
kr56      =         (kr1 % 112.0)
kr1       =         krl1
kr57      =         (kr1 % 112.0)
kr1       =         krl1
kr58      =         (kr1 % 112.0)
kr1       =         krl1
kr59      =         (kr1 % 112.0)
kr1       =         krl1
kr60      =         (kr1 % 112.0)
kr1       =         krl1
kr61      =         (kr1 % 112.0)
kr1       =         krl1
kr62      =         (kr1 % 112.0)
kr1       =         krl1
kr63      =         (kr1 % 112.0)
kr1       =         krl1
kr64      =         (kr1 % 112.0)
kr1       =         krl1
kr65      =         (kr1 % 112.0)
kr1       =         krl1
kr66      =         (kr1 % 112.0)
kr1       =         krl1
kr67      =         (kr1 % 112.0)
kr1       =         krl1
kr68      =         (kr1 % 112.0)
kr1       =         krl1
kr69      =         (kr1 % 112.0)
kr1       =         krl1
kr70      =         (kr1 % 112.0)
kr1       =         krl1
kr71      =         (kr1 % 112.0)
kr1       =         krl1
kr72      =         (kr1 % 112.0)
kr1       =         krl1
kr73      =         (kr1 % 112.0)
kr1       =         krl1
kr74      =         (kr1 % 112.0)
kr1       =         krl1
kr75      =         (kr1 % 112.0)
kr1       =         krl1
kr76      =         (kr1 % 112.0)
kr1       =         krl1
kr77      =         (kr1 % 112.0)
kr1       =         krl1
kr78      =         (kr1 % 112.0)
kr1       =         krl1
kr79      =         (kr1 % 112.0)
kr1       =         krl1
kr80      =         (kr1 % 112.0)
kr1       =         krl1
kr81      =         (kr1 % 112.0)
kr1       =         krl1
kr82      =         (kr1 % 112.0)
kr1       =         krl1
kr83      =         (kr1 % 112.0)
kr1       =         krl1
kr84      =         (kr1 % 112.0)
kr1       =         krl1
kr85      =         (kr1 % 112.0)
kr1       =         krl1
kr86      =         (kr1 % 112.0)
kr1       =         krl1
kr87      =         (kr1 % 112.0)
kr1       =         krl1
kr88      =         (kr1 % 112.0)
kr1       =         krl1
kr89      =         (kr1 % 112.0)
kr1       =         krl1
kr90      =         (kr1 % 112.0)
kr1       =         krl1
kr91      =         (kr1 % 112.0)
kr1       =         krl1
kr92      =         (kr1 % 112.0)
kr1       =         krl1
kr93      =         (kr1 % 112.0)
kr1       =         krl1
kr94      =         (kr1 % 112.0)
kr1       =         krl1
kr95      =         (kr1 % 112.0)
kr1       =         krl1
kr96      =         (kr1 % 112.0)
kr1       =         krl1
kr97      =         (kr1 % 112.0)
kr1       =         krl1
kr98      =         (kr1 % 112.0)
kr1       =         krl1
kr99      =         (kr1 % 112.0)
kr1       =         krl1
kr100     =         (kr1 % 112.0)
kr1       =         krl1
kr101     =         (kr1 % 112.0)
kr1       =         krl1
kr102     =         (kr1 % 112.0)
kr1       =         krl1
kr103     =         (kr1 % 112.0)
kr1       =         krl1
kr104     =         (kr1 % 112.0)
kr1       =         krl1
kr105     =         (kr1 % 112.0)
kr1       =         krl1
kr106     =         (kr1 % 112.0)
kr1       =         krl1
kr107     =         (kr1 % 112.0)
kr1       =         krl1
kr108     =         (kr1 % 112.0)
kr1       =         krl1
kr109     =         (kr1 % 112.0)
kr1       =         krl1
kr110     =         (kr1 % 112.0)
kr1       =         krl1
kr111     =         (kr1 % 112.0)
kr1       =         krl1
kr112     =         (kr1 % 112.0)
kr1       =         krl1
kr113     =         (kr1 % 112.0)
          if (111.0 == kr113) then
kr1       =         0.0
          else
kr1       =         1.0
          endif
          if (110.0 == kr112) then
kr113     =         0.0
          else
kr113     =         kr1
          endif
          if (109.0 == kr111) then
kr1       =         0.0
          else
kr1       =         kr113
          endif
          if (108.0 == kr110) then
kr111     =         0.0
          else
kr111     =         kr1
          endif
          if (107.0 == kr109) then
kr1       =         0.0
          else
kr1       =         kr111
          endif
          if (106.0 == kr108) then
kr109     =         0.0
          else
kr109     =         kr1
          endif
          if (105.0 == kr107) then
kr1       =         0.0
          else
kr1       =         kr109
          endif
          if (104.0 == kr106) then
kr107     =         0.0
          else
kr107     =         kr1
          endif
          if (103.0 == kr105) then
kr1       =         0.0
          else
kr1       =         kr107
          endif
          if (102.0 == kr104) then
kr105     =         0.0
          else
kr105     =         kr1
          endif
          if (101.0 == kr103) then
kr1       =         0.0
          else
kr1       =         kr105
          endif
          if (100.0 == kr102) then
kr103     =         0.0
          else
kr103     =         kr1
          endif
          if (99.0 == kr101) then
kr1       =         0.0
          else
kr1       =         kr103
          endif
          if (98.0 == kr100) then
kr101     =         0.0
          else
kr101     =         kr1
          endif
          if (97.0 == kr99) then
kr1       =         0.0
          else
kr1       =         kr101
          endif
          if (96.0 == kr98) then
kr99      =         0.0
          else
kr99      =         kr1
          endif
          if (95.0 == kr97) then
kr1       =         0.0
          else
kr1       =         kr99
          endif
          if (94.0 == kr96) then
kr97      =         0.0
          else
kr97      =         kr1
          endif
          if (93.0 == kr95) then
kr1       =         0.0
          else
kr1       =         kr97
          endif
          if (92.0 == kr94) then
kr95      =         0.0
          else
kr95      =         kr1
          endif
          if (91.0 == kr93) then
kr1       =         0.0
          else
kr1       =         kr95
          endif
          if (90.0 == kr92) then
kr93      =         1.5
          else
kr93      =         kr1
          endif
          if (89.0 == kr91) then
kr1       =         1.0
          else
kr1       =         kr93
          endif
          if (88.0 == kr90) then
kr91      =         1.0
          else
kr91      =         kr1
          endif
          if (87.0 == kr89) then
kr1       =         1.25
          else
kr1       =         kr91
          endif
          if (86.0 == kr88) then
kr89      =         1.125
          else
kr89      =         kr1
          endif
          if (85.0 == kr87) then
kr1       =         0.0
          else
kr1       =         kr89
          endif
          if (84.0 == kr86) then
kr87      =         1.0
          else
kr87      =         kr1
          endif
          if (83.0 == kr85) then
kr1       =         0.0
          else
kr1       =         kr87
          endif
          if (82.0 == kr84) then
kr85      =         1.5
          else
kr85      =         kr1
          endif
          if (81.0 == kr83) then
kr1       =         1.0
          else
kr1       =         kr85
          endif
          if (80.0 == kr82) then
kr83      =         1.0
          else
kr83      =         kr1
          endif
          if (79.0 == kr81) then
kr1       =         0.0
          else
kr1       =         kr83
          endif
          if (78.0 == kr80) then
kr81      =         0.0
          else
kr81      =         kr1
          endif
          if (77.0 == kr79) then
kr1       =         0.0
          else
kr1       =         kr81
          endif
          if (76.0 == kr78) then
kr79      =         0.0
          else
kr79      =         kr1
          endif
          if (75.0 == kr77) then
kr1       =         0.0
          else
kr1       =         kr79
          endif
          if (74.0 == kr76) then
kr77      =         1.5
          else
kr77      =         kr1
          endif
          if (73.0 == kr75) then
kr1       =         1.0
          else
kr1       =         kr77
          endif
          if (72.0 == kr74) then
kr75      =         1.0
          else
kr75      =         kr1
          endif
          if (71.0 == kr73) then
kr1       =         1.25
          else
kr1       =         kr75
          endif
          if (70.0 == kr72) then
kr73      =         1.125
          else
kr73      =         kr1
          endif
          if (69.0 == kr71) then
kr1       =         0.0
          else
kr1       =         kr73
          endif
          if (68.0 == kr70) then
kr71      =         1.0
          else
kr71      =         kr1
          endif
          if (67.0 == kr69) then
kr1       =         0.0
          else
kr1       =         kr71
          endif
          if (66.0 == kr68) then
kr69      =         1.5
          else
kr69      =         kr1
          endif
          if (65.0 == kr67) then
kr1       =         1.0
          else
kr1       =         kr69
          endif
          if (64.0 == kr66) then
kr67      =         1.0
          else
kr67      =         kr1
          endif
          if (63.0 == kr65) then
kr1       =         0.0
          else
kr1       =         kr67
          endif
          if (62.0 == kr64) then
kr65      =         0.0
          else
kr65      =         kr1
          endif
          if (61.0 == kr63) then
kr1       =         0.0
          else
kr1       =         kr65
          endif
          if (60.0 == kr62) then
kr63      =         0.0
          else
kr63      =         kr1
          endif
          if (59.0 == kr61) then
kr1       =         0.0
          else
kr1       =         kr63
          endif
          if (58.0 == kr60) then
kr61      =         1.5
          else
kr61      =         kr1
          endif
          if (57.0 == kr59) then
kr1       =         1.0
          else
kr1       =         kr61
          endif
          if (56.0 == kr58) then
kr59      =         1.0
          else
kr59      =         kr1
          endif
          if (55.0 == kr57) then
kr1       =         1.25
          else
kr1       =         kr59
          endif
          if (54.0 == kr56) then
kr57      =         1.125
          else
kr57      =         kr1
          endif
          if (53.0 == kr55) then
kr1       =         0.0
          else
kr1       =         kr57
          endif
          if (52.0 == kr54) then
kr55      =         1.0
          else
kr55      =         kr1
          endif
          if (51.0 == kr53) then
kr1       =         0.0
          else
kr1       =         kr55
          endif
          if (50.0 == kr52) then
kr53      =         1.5
          else
kr53      =         kr1
          endif
          if (49.0 == kr51) then
kr1       =         1.0
          else
kr1       =         kr53
          endif
          if (48.0 == kr50) then
kr51      =         1.0
          else
kr51      =         kr1
          endif
          if (47.0 == kr49) then
kr1       =         0.0
          else
kr1       =         kr51
          endif
          if (46.0 == kr48) then
kr49      =         0.0
          else
kr49      =         kr1
          endif
          if (45.0 == kr47) then
kr1       =         0.0
          else
kr1       =         kr49
          endif
          if (44.0 == kr46) then
kr47      =         0.0
          else
kr47      =         kr1
          endif
          if (43.0 == kr45) then
kr1       =         0.0
          else
kr1       =         kr47
          endif
          if (42.0 == kr44) then
kr45      =         1.5
          else
kr45      =         kr1
          endif
          if (41.0 == kr43) then
kr1       =         1.0
          else
kr1       =         kr45
          endif
          if (40.0 == kr42) then
kr43      =         1.0
          else
kr43      =         kr1
          endif
          if (39.0 == kr41) then
kr1       =         1.25
          else
kr1       =         kr43
          endif
          if (38.0 == kr40) then
kr41      =         1.125
          else
kr41      =         kr1
          endif
          if (37.0 == kr39) then
kr1       =         0.0
          else
kr1       =         kr41
          endif
          if (36.0 == kr38) then
kr39      =         1.0
          else
kr39      =         kr1
          endif
          if (35.0 == kr37) then
kr1       =         0.0
          else
kr1       =         kr39
          endif
          if (34.0 == kr36) then
kr37      =         1.5
          else
kr37      =         kr1
          endif
          if (33.0 == kr35) then
kr1       =         1.0
          else
kr1       =         kr37
          endif
          if (32.0 == kr34) then
kr35      =         1.0
          else
kr35      =         kr1
          endif
          if (31.0 == kr33) then
kr1       =         0.0
          else
kr1       =         kr35
          endif
          if (30.0 == kr32) then
kr33      =         0.0
          else
kr33      =         kr1
          endif
          if (29.0 == kr31) then
kr1       =         0.0
          else
kr1       =         kr33
          endif
          if (28.0 == kr30) then
kr31      =         0.0
          else
kr31      =         kr1
          endif
          if (27.0 == kr29) then
kr1       =         0.0
          else
kr1       =         kr31
          endif
          if (26.0 == kr28) then
kr29      =         1.5
          else
kr29      =         kr1
          endif
          if (25.0 == kr27) then
kr1       =         1.0
          else
kr1       =         kr29
          endif
          if (24.0 == kr26) then
kr27      =         1.0
          else
kr27      =         kr1
          endif
          if (23.0 == kr25) then
kr1       =         1.25
          else
kr1       =         kr27
          endif
          if (22.0 == kr24) then
kr25      =         1.125
          else
kr25      =         kr1
          endif
          if (21.0 == kr23) then
kr1       =         0.0
          else
kr1       =         kr25
          endif
          if (20.0 == kr22) then
kr23      =         1.0
          else
kr23      =         kr1
          endif
          if (19.0 == kr21) then
kr1       =         0.0
          else
kr1       =         kr23
          endif
          if (18.0 == kr20) then
kr21      =         1.5
          else
kr21      =         kr1
          endif
          if (17.0 == kr19) then
kr1       =         1.0
          else
kr1       =         kr21
          endif
          if (16.0 == kr18) then
kr19      =         1.0
          else
kr19      =         kr1
          endif
          if (15.0 == kr17) then
kr1       =         0.0
          else
kr1       =         kr19
          endif
          if (14.0 == kr16) then
kr17      =         0.0
          else
kr17      =         kr1
          endif
          if (13.0 == kr15) then
kr1       =         0.0
          else
kr1       =         kr17
          endif
          if (12.0 == kr14) then
kr15      =         0.0
          else
kr15      =         kr1
          endif
          if (11.0 == kr13) then
kr1       =         0.0
          else
kr1       =         kr15
          endif
          if (10.0 == kr12) then
kr13      =         1.5
          else
kr13      =         kr1
          endif
          if (9.0 == kr11) then
kr1       =         1.0
          else
kr1       =         kr13
          endif
          if (8.0 == kr10) then
kr11      =         1.0
          else
kr11      =         kr1
          endif
          if (7.0 == kr9) then
kr1       =         1.25
          else
kr1       =         kr11
          endif
          if (6.0 == kr8) then
kr9       =         1.125
          else
kr9       =         kr1
          endif
          if (5.0 == kr7) then
kr1       =         0.0
          else
kr1       =         kr9
          endif
          if (4.0 == kr6) then
kr7       =         1.0
          else
kr7       =         kr1
          endif
          if (3.0 == kr5) then
kr1       =         0.0
          else
kr1       =         kr7
          endif
          if (2.0 == kr4) then
kr5       =         1.5
          else
kr5       =         kr1
          endif
          if (1.0 == kr3) then
kr1       =         1.0
          else
kr1       =         kr5
          endif
          if (0.0 == kr2) then
kr3       =         1.0
          else
kr3       =         kr1
          endif
ir354     =         7.07
kr1       =         cpspch(ir354)
kr2       =         (kr1 / 2.0)
kr1       =         (kr3 * kr2)
          event     "i", ir15, ir16, ir17, kr1, ir3
kr1       =         krl1
kr2       =         (kr1 + 1.0)
krl1      =         kr2
          endif
S366      sprintf   "p1_%d", ir3
ar0       chnget    S366
          chnclear  S366
arl2      init      0.0
arl2      =         ar0
ar0       =         arl2
          outall    ar0*3
kr1       =         krl0
S381      sprintf   "alive_%d", ir3
          chnset    kr1, S381
          endin

          instr     20
krl0      init      10.0
ir3       FreePort
krl1      init      0.0
ir7       =         3.0
kr0       metro     ir7
          if (kr0 == 1.0) then
kr0       =         krl1
krl0      =         2.0
ir15      =         18
ir16      =         0.0
ir17      =         6.25e-2
kr1       =         krl1
kr2       =         (kr1 % 10.0)
kr1       =         krl1
kr3       =         (kr1 % 10.0)
kr1       =         krl1
kr4       =         (kr1 % 10.0)
kr1       =         krl1
kr5       =         (kr1 % 10.0)
kr1       =         krl1
kr6       =         (kr1 % 10.0)
kr1       =         krl1
kr7       =         (kr1 % 10.0)
kr1       =         krl1
kr8       =         (kr1 % 10.0)
kr1       =         krl1
kr9       =         (kr1 % 10.0)
kr1       =         krl1
kr10      =         (kr1 % 10.0)
kr1       =         krl1
kr11      =         (kr1 % 10.0)
          if (9.0 == kr11) then
kr1       =         0.0
          else
kr1       =         0.0
          endif
          if (8.0 == kr10) then
kr11      =         0.0
          else
kr11      =         kr1
          endif
          if (7.0 == kr9) then
kr1       =         1.5
          else
kr1       =         kr11
          endif
          if (6.0 == kr8) then
kr9       =         1.6666666666666667
          else
kr9       =         kr1
          endif
          if (5.0 == kr7) then
kr1       =         2.0
          else
kr1       =         kr9
          endif
          if (4.0 == kr6) then
kr7       =         0.0
          else
kr7       =         kr1
          endif
          if (3.0 == kr5) then
kr1       =         1.5
          else
kr1       =         kr7
          endif
          if (2.0 == kr4) then
kr5       =         1.25
          else
kr5       =         kr1
          endif
          if (1.0 == kr3) then
kr1       =         1.0
          else
kr1       =         kr5
          endif
          if (0.0 == kr2) then
kr3       =         0.0
          else
kr3       =         kr1
          endif
ir48      =         7.07
kr1       =         cpspch(ir48)
kr2       =         (kr1 * 2.0)
kr1       =         (kr3 * kr2)
          event     "i", ir15, ir16, ir17, kr1, ir3
kr1       =         krl1
kr2       =         (kr1 + 1.0)
krl1      =         kr2
          endif
S60       sprintf   "p1_%d", ir3
ar0       chnget    S60
          chnclear  S60
arl2      init      0.0
arl2      =         ar0
ar0       =         arl2
          outall    ar0*3
kr1       =         krl0
S75       sprintf   "alive_%d", ir3
          chnset    kr1, S75
          endin

          instr     19
krl0      init      10.0
ir3       FreePort
krl1      init      0.0
ir7       =         6.0
kr0       metro     ir7
          if (kr0 == 1.0) then
kr0       =         krl1
krl0      =         2.0
ir15      =         18
ir16      =         0.0
ir17      =         6.25e-2
kr1       =         krl1
kr2       =         (kr1 % 10.0)
kr1       =         krl1
kr3       =         (kr1 % 10.0)
kr1       =         krl1
kr4       =         (kr1 % 10.0)
kr1       =         krl1
kr5       =         (kr1 % 10.0)
kr1       =         krl1
kr6       =         (kr1 % 10.0)
kr1       =         krl1
kr7       =         (kr1 % 10.0)
kr1       =         krl1
kr8       =         (kr1 % 10.0)
kr1       =         krl1
kr9       =         (kr1 % 10.0)
kr1       =         krl1
kr10      =         (kr1 % 10.0)
kr1       =         krl1
kr11      =         (kr1 % 10.0)
          if (9.0 == kr11) then
kr1       =         1.5
          else
kr1       =         1.0
          endif
          if (8.0 == kr10) then
kr11      =         1.6666666666666667
          else
kr11      =         kr1
          endif
          if (7.0 == kr9) then
kr1       =         2.0
          else
kr1       =         kr11
          endif
          if (6.0 == kr8) then
kr9       =         0.0
          else
kr9       =         kr1
          endif
          if (5.0 == kr7) then
kr1       =         0.8888888888888888
          else
kr1       =         kr9
          endif
          if (4.0 == kr6) then
kr7       =         1.5
          else
kr7       =         kr1
          endif
          if (3.0 == kr5) then
kr1       =         0.0
          else
kr1       =         kr7
          endif
          if (2.0 == kr4) then
kr5       =         1.25
          else
kr5       =         kr1
          endif
          if (1.0 == kr3) then
kr1       =         1.125
          else
kr1       =         kr5
          endif
          if (0.0 == kr2) then
kr3       =         1.0
          else
kr3       =         kr1
          endif
ir48      =         7.07
kr1       =         cpspch(ir48)
kr2       =         (kr3 * kr1)
          event     "i", ir15, ir16, ir17, kr2, ir3
kr1       =         krl1
kr2       =         (kr1 + 1.0)
krl1      =         kr2
          endif
S59       sprintf   "p1_%d", ir3
ar0       chnget    S59
          chnclear  S59
arl2      init      0.0
arl2      =         ar0
ar0       =         arl2
          outall    ar0*3
kr1       =         krl0
S74       sprintf   "alive_%d", ir3
          chnset    kr1, S74
          endin

          instr     18
ir1       =         1.0
ar0       pinkish   ir1
arl0      init      0.0
kr0       linseg    0.0, 5.0e-2, 1.0, 1.0, 1.0
ar1       upsamp    kr0
kr0       linsegr   1.0, 1.0, 1.0, 0.15, 0.0
ar2       upsamp    kr0
ar3       =         (ar1 * ar2)
ir9       =         p4
kr0       vco2ft    ir9, 3
ar1       oscilikt  ir1, ir9, kr0
kr0       linseg    1.5, p3, 0.1, 1.0, 0.1
kr1       =         (p4 * kr0)
ar2       tone      ar0, kr1
ar0       =         (ar1 + ar2)
ar1       =         (ar3 * ar0)
arl0      =         ar1
ar0       =         arl0
S21       sprintf   "p1_%d", p5
          chnmix    ar0, S21
S24       sprintf   "alive_%d", p5
kr0       chnget    S24
          if (kr0 < -10.0) then
          turnoff
          endif
kr1       =         (kr0 - 1.0)
          chnset    kr1, S24
          endin
</CsInstruments>
<CsScore>
f 0 180
f 2 0 8192 10 1.0

i 26 0.0 -1.0
i 25 0.0 -1.0
i 23 0.0 -1.0
</CsScore>
</CsoundSynthesizer>
