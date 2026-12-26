<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-phase-mod-synth.csd: Phase Modulation with Seven Operators
; Unknown author. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Make sure CsOptions are not ignored in the preferences,
; Otherwise Realtime MIDI input will not work.

          chn_k     "op7amp", 3
          chn_k     "op7ratio", 3

          chn_k     "op7att", 3
          chn_k     "op7dec", 3
          chn_k     "op7sus", 3
          chn_k     "op7rel", 3

          chn_k     "op6amp", 3
          chn_k     "op6ratio", 3

          chn_k     "op6att", 3
          chn_k     "op6dec", 3
          chn_k     "op6sus", 3
          chn_k     "op6rel", 3

          chn_k     "op5amp", 3
          chn_k     "op5ratio", 3

          chn_k     "op5att", 3
          chn_k     "op5dec", 3
          chn_k     "op5sus", 3
          chn_k     "op5rel", 3

          chn_k     "op4amp", 3
          chn_k     "op4ratio", 3

          chn_k     "op4att", 3
          chn_k     "op4dec", 3
          chn_k     "op4sus", 3
          chn_k     "op4rel", 3

          chn_k     "op3amp", 3
          chn_k     "op3ratio", 3

          chn_k     "op3att", 3
          chn_k     "op3dec", 3
          chn_k     "op3sus", 3
          chn_k     "op3rel", 3

          chn_k     "op2amp", 3
          chn_k     "op2ratio", 3

          chn_k     "op2att", 3
          chn_k     "op2dec", 3
          chn_k     "op2sus", 3
          chn_k     "op2rel", 3

          chn_k     "op1amp", 3
          chn_k     "op1ratio", 3

          chn_k     "op1att", 3
          chn_k     "op1dec", 3
          chn_k     "op1sus", 3
          chn_k     "op1rel", 3

          chn_k     "fb1", 3

          instr     1
; icps cpsmidi
icps      =         cpsmidinn(p4)

kop7amp   init      0.882873  ; Operator 7: Amplitude, 0 to 1
kop7ratio init      1         ; Operator 7: Ratio, 0 to 12

kop7att   init      1.85216   ; Operator 7: A, 1e-06 to 3
kop7dec   init      0.12376   ; Operator 7: D, 1e-06 to 2
kop7sus   init      0.0154516 ; Operator 7: S, 0 to 1
kop7rel   init      1.01259   ; Operator 7: R, 1e-06 to 4

kop6amp   init      0.61456   ; Operator 6: Amplitude, 0 to 1
kop6ratio init      5         ; Operator 6: Ratio, 0 to 12

kop6att   init      1.79552   ; Operator 6: A, 1e-06 to 3
kop6dec   init      0.565831  ; Operator 6: D, 1e-06 to 2
kop6sus   init      0.704098  ; Operator 6: S, 0 to 1
kop6rel   init      0.916266  ; Operator 6: R, 1e-06 to 4

kop5amp   init      0.712429  ; Operator 5: Amplitude, 0 to 1
kop5ratio init      1         ; Operator 5: Ratio, 0 to 12

kop5att   init      1.51931   ; Operator 5: A, 1e-06 to 3
kop5dec   init      0.760903  ; Operator 5: D, 1e-06 to 2
kop5sus   init      0.272951  ; Operator 5: S, 0 to 1
kop5rel   init      0.611716  ; Operator 5: R, 1e-06 to 4

kop4amp   init      0.0282205 ; Operator 4: Amplitude, 0 to 1
kop4ratio init      3         ; Operator 4: Ratio, 0 to 12

kop4att   init      1.85547   ; Operator 4: A, 1e-06 to 3
kop4dec   init      1.85547   ; Operator 4: D, 1e-06 to 2
kop4sus   init      1         ; Operator 4: S, 0 to 1
kop4rel   init      0.808821  ; Operator 4: R, 1e-06 to 4

kop3amp   init      0.607939  ; Operator 3: Amplitude, 0 to 1
kop3ratio init      1         ; Operator 3: Ratio, 0 to 12

kop3att   init      0.876041  ; Operator 3: A, 1e-06 to 3
kop3dec   init      0.685323  ; Operator 3: D, 1e-06 to 2
kop3sus   init      0.874917  ; Operator 3: S, 0 to 1
kop3rel   init      0.246831  ; Operator 3: R, 1e-06 to 4

kop2amp   init      0.822461  ; Operator 2: Amplitude, 0 to 1
kop2ratio init      2         ; Operator 2: Ratio, 0 to 12

kop2att   init      1.93253   ; Operator 2: A, 1e-06 to 3
kop2dec   init      0.213936  ; Operator 2: D, 1e-06 to 2
kop2sus   init      0.919564  ; Operator 2: S, 0 to 1
kop2rel   init      1.47231   ; Operator 2: R, 1e-06 to 4

kop1amp   init      0.418431  ; Operator 1: Amplitude, 0 to 1
kop1ratio init      1         ; Operator 1: Ratio, 0 to 12

kop1att   init      0.25791   ; Operator 1: A, 1e-06 to 3
kop1dec   init      0.32575   ; Operator 1: D, 1e-06 to 2
kop1sus   init      0.261185  ; Operator 1: S, 0 to 1
kop1rel   init      1.78433   ; Operator 1: R, 1e-06 to 4

kfb1      init      0         ; Feedback, 0 to 1
aop6      init      0

afase7    phasor    icps*kop7ratio
aop7      table3    afase7+ (kfb1*aop6), 1, 1, 0, 1
aenv7     madsr     i(kop7att), i(kop7dec), i(kop7sus), i(kop7rel)

afase6    phasor    icps*kop6ratio
aop6      table3    afase6+(aop7*kop7amp*aenv7), 1, 1, 0, 1
aenv6     madsr     i(kop6att), i(kop6dec), i(kop6sus), i(kop6rel)

afase5    phasor    icps*kop5ratio
aop5      table3    afase5, 1, 1, 0, 1
aenv5     madsr     i(kop5att), i(kop5dec), i(kop5sus), i(kop5rel)

afase4    phasor    icps*kop4ratio
aop4      table3    afase4+(aop5*kop5amp*aenv5), 1, 1, 0, 1
aenv4     madsr     i(kop4att), i(kop4dec), i(kop4sus), i(kop4rel)

afase3    phasor    icps*kop3ratio
aop3      table3    afase3, 1, 1, 0, 1
aenv3     madsr     i(kop3att), i(kop3dec), i(kop3sus), i(kop3rel)

afase2    phasor    icps*kop2ratio
aop2      table3    afase2+(aop3*kop3amp*aenv3), 1, 1, 0, 1
aenv2     madsr     i(kop2att), i(kop2dec), i(kop2sus), i(kop2rel)

afase1    phasor    icps*kop1ratio
aop1      table3    afase1+(aop2*kop2amp*aenv2)+(aop4*kop4amp*aenv4), 1, 1, 0, 1
aenv1     madsr     i(kop1att), i(kop1dec), i(kop1sus), i(kop1rel)

          outs      ((aop1*kop1amp*aenv1) + (aop6*kop6amp*aenv6))*.37, ((aop1*kop1amp*aenv1) + (aop6*kop6amp*aenv6))*.37
          endin

          instr     99        ; randomize harmonic
krand     random    0, 1
          chnset    krand, "op7amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op7ratio"

krand     random    0.01, 2
          chnset    krand, "op7att"
krand     random    0.01, 1
          chnset    krand, "op7dec"
krand     random    0.01, 1
          chnset    krand, "op7sus"
krand     random    0.01, 2
          chnset    krand, "op7rel"

krand     random    0, 1
          chnset    krand, "op6amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op6ratio"

krand     random    0.01, 2
          chnset    krand, "op6att"
krand     random    0.01, 1
          chnset    krand, "op6dec"
krand     random    0.01, 1
          chnset    krand, "op6sus"
krand     random    0.01, 2
          chnset    krand, "op6rel"

krand     random    0, 1
          chnset    krand, "op5amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op5ratio"

krand     random    0.01, 2
          chnset    krand, "op5att"
krand     random    0.01, 1
          chnset    krand, "op5dec"
krand     random    0.01, 1
          chnset    krand, "op5sus"
krand     random    0.01, 2
          chnset    krand, "op5rel"

krand     random    0, 1
          chnset    krand, "op4amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op4ratio"

krand     random    0.01, 2
          chnset    krand, "op4att"
          chnset    krand, "op4dec"
          chnset    krand, "op4sus"
krand     random    0.01, 2
          chnset    krand, "op4rel"

krand     random    0, 1
          chnset    krand, "op3amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op3ratio"

krand     random    0.01, 2
          chnset    krand, "op3att"
krand     random    0.01, 1
          chnset    krand, "op3dec"
krand     random    0.01, 1
          chnset    krand, "op3sus"
krand     random    0.01, 2
          chnset    krand, "op3rel"

krand     random    0, 1
          chnset    krand, "op2amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op2ratio"

krand     random    0.01, 2
          chnset    krand, "op2att"
krand     random    0.01, 1
          chnset    krand, "op2dec"
krand     random    0.01, 1
          chnset    krand, "op2sus"
krand     random    0.01, 2
          chnset    krand, "op2rel"

krand     random    0, 1
          chnset    krand, "op1amp"
krand     random    -6, 6
krand     =         int(krand)
krand     =         (krand < 0 ? 1/krand : krand)
krand     =         (krand == 0 ? 1 : abs(krand))
          chnset    krand, "op1ratio"

krand     random    0.01, 2
          chnset    krand, "op1att"
krand     random    0.01, 1
          chnset    krand, "op1dec"
krand     random    0.01, 1
          chnset    krand, "op1sus"
krand     random    0.01, 2
          chnset    krand, "op1rel"
krand     random    0, 0.05
          chnset    krand, "fb1"

          turnoff
          endin

          instr     100       ; randomize
krand     random    0, 1
          chnset    krand, "op7amp"
krand     random    0.1, 6
          chnset    krand, "op7ratio"

krand     random    0.01, 2
          chnset    krand, "op7att"
krand     random    0.01, 1
          chnset    krand, "op7dec"
krand     random    0.01, 1
          chnset    krand, "op7sus"
krand     random    0.01, 2
          chnset    krand, "op7rel"

krand     random    0, 1
          chnset    krand, "op6amp"
krand     random    0.1, 6
          chnset    krand, "op6ratio"

krand     random    0.01, 2
          chnset    krand, "op6att"
krand     random    0.01, 1
          chnset    krand, "op6dec"
krand     random    0.01, 1
          chnset    krand, "op6sus"
krand     random    0.01, 2
          chnset    krand, "op6rel"

krand     random    0, 1
          chnset    krand, "op5amp"
krand     random    0.1, 6
          chnset    krand, "op5ratio"

krand     random    0.01, 2
          chnset    krand, "op5att"
krand     random    0.01, 1
          chnset    krand, "op5dec"
krand     random    0.01, 1
          chnset    krand, "op5sus"
krand     random    0.01, 2
          chnset    krand, "op5rel"

krand     random    0, 1
          chnset    krand, "op4amp"
krand     random    0.1, 6
          chnset    krand, "op4ratio"

krand     random    0.01, 2
          chnset    krand, "op4att"
          chnset    krand, "op4dec"
          chnset    krand, "op4sus"
krand     random    0.01, 2
          chnset    krand, "op4rel"

krand     random    0, 1
          chnset    krand, "op3amp"
krand     random    -6, 6
          chnset    krand, "op3ratio"

krand     random    0.01, 2
          chnset    krand, "op3att"
krand     random    0.01, 1
          chnset    krand, "op3dec"
krand     random    0.01, 1
          chnset    krand, "op3sus"
krand     random    0.01, 2
          chnset    krand, "op3rel"

krand     random    0, 1
          chnset    krand, "op2amp"
krand     random    0.1, 6
          chnset    krand, "op2ratio"

krand     random    0.01, 2
          chnset    krand, "op2att"
krand     random    0.01, 1
          chnset    krand, "op2dec"
krand     random    0.01, 1
          chnset    krand, "op2sus"
krand     random    0.01, 2
          chnset    krand, "op2rel"

krand     random    0, 1
          chnset    krand, "op1amp"
krand     random    0.1, 6
          chnset    krand, "op1ratio"

krand     random    0.01, 2
          chnset    krand, "op1att"
krand     random    0.01, 1
          chnset    krand, "op1dec"
krand     random    0.01, 1
          chnset    krand, "op1sus"
krand     random    0.01, 2
          chnset    krand, "op1rel"
krand     random    0, 0.1
          chnset    krand, "fb1"

          turnoff
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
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

i 99  0 1
i 100 0 1
</CsScore>
</CsoundSynthesizer>
