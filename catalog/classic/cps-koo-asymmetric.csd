<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-koo-asymmetric.csd: Asymmetric Symmetry
; Jahwan Koo. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ASYMETRIC SYMETRY BY JAHWAN KOO
; MAR 1, 2000 COMPORCH CLASS SOUND OBJECT PROJECT

; ENDLESS GLISANDO WITH COMB SET REPEAT ITSELF EVERY SINGLE SEC

; HSBOSCIL TAKES TONALITY AND BRIGHTNESS AS ARGUMENTS, RELATIVE TO A BASE
; FREQUENCY (IBASFREQ). TONALITY IS A CYCLIC PARAMETER IN THE LOGARITHMIC OCTAVE,
; BRIGHTNESS IS REALIZED BY MIXING MULTIPLE WEIGHTED OCTAVES. IT IS USEFUL WHEN
; TONE SPACE IS UNDERSTOOD IN A CONCEPT OF POLAR COORDINATES.
; MAKING KTONE A LINE, AND KBRITE A CONSTANT, PRODUCES RISSET'S GLISSANDO.

ga1       init      0
ga2       init      0

          instr     1
kenv      linseg    0, 4, 1, p3-5, 1, 1, 0                    ; INITIAL ENVELOPE
kdamp     linseg    0, 4, 1, p3-15, 1, 11, 0                  ; ADDITIONAL ENV

iamp      =         ampdb(p4)

; IOCTCNT - NUMBER OF OCTAVES USED FOR BRIGHTNESS BLENDING. MUST BE IN THE RANGE 2 TO 10. DEFAULT IS 3.
ioctfn1   =         p9
ioctfn2   =         p10

; KTONE - CYCLIC TONALITY PARAMETER RELATIVE TO IBASFREQ IN LOGARITHMIC OCTAVE, RANGE 0 TO 1, VALUES > 1 CAN BE USED, AND ARE INTERNALLY REDUCED TO FRAC(KTONE).
ktona     linseg    p5, p3-1, p6, 1, p6
ktonb     linseg    p7, p3-1, p8, 1, p8

asig      hsboscil  iamp*kenv, ktona, 0, 200, 1, ioctfn1, 10  ; GLIDING UPWARD
asig1     hsboscil  iamp*kenv, ktonb, 0, 200, 1, ioctfn2, 10  ; GLIDING DOWNWARD

; ENVELOPES FOR COMBS
kenv1     linseg    0, 20, 0, 10, 1, p3-30, 1
kenv2     linseg    0, 40, 0, 10, 1, p3-50, 1
kenv3     linseg    0, 55, 0, 10, 1, p3-65, 1
kenv4     linseg    0, 70, 0, 10, 1, p3-80, 1
kenv5     linseg    0, 80, 0, 10, 1, p3-90, 1
kenv6     linseg    0, 90, 0, 10, 1, p3-100, 1
kenv7     linseg    0, 95, 0, 10, 1, p3-105, 1
kenv8     linseg    0, 100, 0, 10, 1, p3-110, 1

; COMB SET FOE ASIG
ac1       comb      asig*kenv1, 5, 1/200
ac2       comb      asig*kenv2, 5, 1/303
ac3       comb      asig*kenv3, 5, 1/402
ac4       comb      asig*kenv4, 5, 1/516
ac5       comb      asig*kenv5, 5, 1/611
ac6       comb      asig*kenv6, 5, 1/708
ac7       comb      asig*kenv7, 5, 1/815
ac8       comb      asig*kenv8, 5, 1/924
acomb     =         (ac1+ac2+ac3+ac4+ac5+ac6+ac7+ac8)/10

; COMB SET FOR ASIG1
ac11      comb      asig1*kenv1, 5, 1/201
ac12      comb      asig1*kenv2, 5, 1/312
ac13      comb      asig1*kenv3, 5, 1/410
ac14      comb      asig1*kenv4, 5, 1/518
ac15      comb      asig1*kenv5, 5, 1/617
ac16      comb      asig1*kenv6, 5, 1/705
ac17      comb      asig1*kenv7, 5, 1/819
ac18      comb      asig1*kenv8, 5, 1/914
acomb1    =         (ac11+ac12+ac13+ac14+ac15+ac16+ac17+ac18)/10

; PANNING
kpan1     oscil     .5, 3/110, 3
kpan      =         .5+kpan1
kpan3     oscil     .5, 5.5/120, 3
kpan2     =         .5+kpan3

aleft1    =         asig+(acomb1*kpan2+acomb*(1-kpan2))/2*kdamp
aright1   =         asig1+(acomb*kpan2+acomb1*(1-kpan2))/2*kdamp

; LO FQ CUT
kcf       expseg    20, 40, 20, p3-100, 500, 20, 20, 40, 20
ahp       butterhp  aleft1, kcf
ahp1      butterhp  aright1, kcf

          outs ((ahp*kenv)/7992)*0.26, ((ahp1*kenv)/7992)*0.26
ga1       =         (ga1+ahp*kenv)*.7
ga2       =         (ga2+ahp1*kenv)*.7
          endin

          instr     100                                       ; REV SOUNDS ONLY AT THE END
kenv      expseg    .001, 140, .001, 10, 1, p3-150, .001
arvb1     reverb2   ga1, 15, .7
arvb2     reverb2   ga2, 15, .7
          outs ((arvb1*kenv)/7992)*0.26, ((arvb2*kenv)/7992)*0.26
ga1       =         0
ga2       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1 1 1 1  ; SYNTH WAVE
f 2 0 4096 -19 1 0.5 270 0.5  ; BLENDING WINDOW
; partial # strength phase DC offset
f 3 0 4096 10 1
f 4 0 4096 -7 0 2048 1 2048 0

;  ST DUR AMP  KTONES  IOCTCNT
; P5 P6 P7 P8 P9 P10
i 1 0  150 60 0 1 1 0 2 2
i 1 5  145 60 1 0 0 1 . .
i 1 10 140 60 0 1 1 0 . .
i 1 15 135 60 1 0 0 1 . .
i 1 20 130 60 0 1 1 0 . .
i 1 24 126 60 1 0 0 1 . .
i 1 27 123 60 0 1 1 0 . .
i 1 29 121 60 1 0 0 1 . .
i 1 31 119 60 0 1 1 0 . .

i 1 33  117 60 1 0 0 1 . .
i 1 34  116 60 0 1 1 0 . .
i 1 35  115 60 1 0 0 1 . .
i 1 36  114 60 0 1 1 0 . .
i 1 37  113 60 1 0 0 1 . .
i 1 38  112 60 0 1 1 0 . .
i 1 39  111 60 1 0 0 1 . .
i 1 40  110 60 0 1 1 0 . .
i 1 41  109 60 1 0 0 1 . .
i 1 42  108 60 0 1 1 0 . .
i 1 43  107 60 1 0 0 1 . .
i 1 44  106 60 0 1 1 0 . .
i 1 45  105 60 1 0 0 1 . .
i 1 46  104 60 0 1 1 0 . .
i 1 47  103 60 1 0 0 1 . .
i 1 48  102 60 0 1 1 0 . .
i 1 49  101 60 1 0 0 1 . .
i 1 50  100 60 0 1 1 0 . .
i 1 51  99 60 1 0 0 1 . .
i 1 52  98 60 0 1 1 0 . .
i 1 53  97 60 1 0 0 1 . .
i 1 54  96 60 0 1 1 0 . .
i 1 55  95 60 1 0 0 1 . .
i 1 56  94 60 0 1 1 0 . .
i 1 57  93 60 1 0 0 1 . .
i 1 58  92 60 0 1 1 0 . .
i 1 59  91 60 1 0 0 1 . .
i 1 60  90 60 0 1 1 0 . .
i 1 61  89 60 1 0 0 1 . .
i 1 62  88 60 0 1 1 0 . .
i 1 63  87 60 1 0 0 1 . .
i 1 64  86 60 0 1 1 0 . .
i 1 65  85 60 1 0 0 1 . .
i 1 66  84 60 0 1 1 0 . .
i 1 67  83 60 1 0 0 1 . .
i 1 68  82 60 0 1 1 0 . .
i 1 69  81 .  1 0 0 1 . .
i 1 70  80 .  0 1 1 0 . .
i 1 71  79 .  1 0 0 1 . .
i 1 72  78 .  0 1 1 0 . .
i 1 73  77 .  1 0 0 1 . .
i 1 74  76 .  0 1 1 0 . .
i 1 75  75 .  1 0 0 1 . .
i 1 76  74 .  0 1 1 0 . .
i 1 77  73 .  1 0 0 1 . .
i 1 78  72 .  0 1 1 0 . .
i 1 79  71 .  1 0 0 1 . .
i 1 80  70 .  0 1 1 0 . .
i 1 81  69 60 1 0 0 1 . .
i 1 82  68 60 0 1 1 0 . .
i 1 83  67 60 1 0 0 1 . .
i 1 84  66 60 0 1 1 0 . .
i 1 85  65 60 1 0 0 1 . .
i 1 86  64 60 0 1 1 0 . .
i 1 87  63 60 1 0 0 1 . .
i 1 88  62 60 0 1 1 0 . .
i 1 89  61 60 1 0 0 1 . .
i 1 90  60 60 0 1 1 0 . .
i 1 91  59 60 1 0 0 1 . .
i 1 92  58 60 0 1 1 0 . .
i 1 93  57 60 1 0 0 1 . .
i 1 94  56 60 0 1 1 0 . .
i 1 95  55 60 1 0 0 1 . .
i 1 96  54 60 0 1 1 0 . .
i 1 97  53 60 1 0 0 1 . .
i 1 98  52 60 0 1 1 0 . .
i 1 99  51 60 1 0 0 1 . .
i 1 100 50 60 0 1 1 0 . .
i 1 101 49 60 1 0 0 1 . .
i 1 102 48 60 0 1 1 0 . .
i 1 103 47 60 1 0 0 1 . .
i 1 104 46 60 0 1 1 0 . .
i 1 105 45 60 1 0 0 1 . .
i 1 106 44 60 0 1 1 0 . .
i 1 107 43 60 1 0 0 1 . .
i 1 108 42 60 0 1 1 0 . .
i 1 109 41 60 1 0 0 1 . .
i 1 110 40 60 0 1 1 0 . .
i 1 111 39 60 1 0 0 1 . .
i 1 112 38 60 0 1 1 0 . .
i 1 113 37 60 1 0 0 1 . .
i 1 114 36 60 0 1 1 0 . .
i 1 115 35 60 1 0 0 1 . .
i 1 116 34 60 0 1 1 0 . .
i 1 117 33 60 1 0 0 1 . .
i 1 118 32 60 0 1 1 0 . .

i 1 121 29 60 1 0 0 1 . .
i 1 122 28 60 0 1 1 0 . .

i 1 125 25 60 1 0 0 1 . .
i 1 126 24 60 0 1 1 0 . .

i 1 129 21 60 1 0 0 1 . .

; REV
i 100 0 175
</CsScore>
</CsoundSynthesizer>
