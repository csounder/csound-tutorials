<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-tuning-in.csd: Tuning-In, an Excerpt
; Kari Väkevä. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; TuningIn__02.orc
; By Kari Vakeva, 2002 (c)

          zakinit   56, 1                 ; (declare and initialize globals)

; NOTE to the reader:
; These instruments are for (metallic) percussive sounds.
; First there are instuments 90-94 that are excitement (etc.) signal generators.
; The instrument 95 is a string resonator (streson instruction).
; Finally the excitement signal (or damping) goes to instrument 97 - metallic resonator
; that outputs the sound.

; instr 90  --  FM metallic sound excitation sender
; Oscillator network that generates output for excitation
; to other instruments.
; p4      : amps
; p5 - p7 : frequency coefficients
; p8 - p9 : AM coefficients
; p10 : function table for audio signal gen
; p11 : function table for FM gen
; p12 : function table for AM gen
; p13 : end amps (exponential envelope from start)
; p14 : output ch
          instr     90
izout     =         p14
a1        expon     1.0, p3, p13
a2        linseg    0, 0.001, 1.0, (0.9*p3 - 0.001), 0.9, (0.1*p3), 0
a3        =         a1*a2

a7        oscil     p6*0.1, p7*0.2, p11   ; ("complex" oscillator network before input into fm part)
a7b       oscil     a7, p6*0.3, p11
a7c       oscil     a7b, a7, p11
a7d       oscil     p7*0.4, a7c, p11
a7e       oscil     p6*0.5, a7d, p11
a8        =         a7+a7b+a7c+a7d+a7e

a4        oscil     p5*p6, p5*p7*a8, p11  ; fm
a4b       =         (p5 + a4)*1.1+0.01*p7
a4c       =         (p5 + a4)*0.9+0.02*p7
a4d       =         (p5 + a4)*1.2+0.03*p7
a4e       =         (p5 + a4)*0.8+0.04*p7
a5        oscil     p4*p8, p9, p12        ; am
a5b       =         (p4 + a5)*(0.5 + p8/3)
a5c       =         (p4 + a5)*(0.4 + p8/3)
a5d       =         (p4 + a5)*(0.2 + p8/3)
a5e       =         (p4 + a5)*(0.1 + p8/3)

a6        oscil     p4+a5, p5+a4, p10     ; audio signal gen1
a6b       oscil     a5b, a4b, p10         ; audio signal gen2
a6c       oscil     a5c, a4c, p10         ; audio signal gen3
a6d       oscil     a5d, a4d, p10         ; audio signal gen4
a6e       oscil     a5e, a4e, p10         ; audio signal gen5
a6_       =         a6+a6b+a6c+a6d+a6e
a6x       balance   a6_, a6
a6z       =         0.5*a6x
aout      =         a6z*a3
          zawm      aout, izout
          endin

; instr 91 - FOG metallic sound excitation sender
; Device that generates output for excitation
; to other instruments.
; p4  : amps
; p5  : trans start for FOG
; p6  : trans end for FOG
; p7  : attack time
; p8  : attack amps
; p9  : sustain amps
; p10 : release time
; p11 : output ch
; p12, p13 : FOG dens
; p14, p15 : FOG phs
; p16, p17 : FOG oct
; p18, p19 : FOG band
; p20, p21 : FOG ris
; p22, p23 : FOG dur
; p24, p25 : FOG dec
; p26, p27 : FOG function tables A and B (respectively)
          instr     91
aenv      linseg    0, p7, p8, (p3-p7-p10), p9, p10, 0
aexpon    expon     p8, p3, p9            ; ('deepen' the decay range! - for percussive excitation)
amp       =         p4*aenv*aexpon
atrans    expon     p5, p3, p6
izout     =         p11
adens     expon     p12, p3, p13
aphs      line      p14, p3, p15
koct      line      p16, p3, p17
kband     expon     p18, p3, p19
kris      line      p20, p3, p21
kdur      line      p22, p3, p23
kdec      line      p24, p3, p25
iolaps    =         1000
ifna      =         p26
ifnb      =         p27
itotdur   =         p3
aout      fog       amp, adens, atrans, aphs, koct, kband, kris, kdur, kdec, iolaps, ifna, ifnb, itotdur
          zawm      aout, izout
          endin

; instr 92 - Generator
; Device that generates output for excitation
; to other instruments.
; p4  : amps
; p5  : frq1
; p6  : frq2
; p7  : attack time
; p8  : attack amps
; p9  : sustain amps
; p10 : release time
; p11 : function for oscil
; p12 : output ch
; p13 : modulation frq
          instr     92
ke1       linseg    0, p7, p8, (p3-p7-p10), p9, p10, 0
ke2       expseg    1.0, p3, 0.000001
kenv      =         ke1*ke2
kamp      =         p4*kenv
ifrq1     =         p5
ifrq2     =         p6
kfrq_     expseg    ifrq1, p3, ifrq2
ifn       =         p11
iz        =         p12
kmfr      =         p13

kfrq0     =         kfrq_*4/(20 - 19.3*ke2)
kfrq      =         (kfrq0 < 20000 ? kfrq0 : 20000) ; (avoid aliasing)
kfm       oscil     kfrq, kmfr, ifn

aout      oscil     kamp, kfrq+kfm, ifn
          zawm      aout, iz
          endin

; instr 93 - modulator signal generator device
; Device that generates output for modulation
; to other instruments.
; p4  : amps
; p5  : frq1
; p6  : frq2
; p7  : attack time
; p8  : attack amps
; p9  : sustain amps
; p10 : release time
; p11 : function for oscil
; p12 : output ch
; p13 : rand signal component balance
          instr     93
ke1       linseg    0, p7, p8, (p3-p7-p10), p9, p10, 0
ke2       expseg    1.0, p3, 0.1
kenv      =         ke1*ke2
kamp      =         p4*kenv
ifrq1     =         p5
ifrq2     =         p6
kfrq      expseg    ifrq1, p3, ifrq2
ifn       =         p11
iz        =         p12
arnd_     rand      p13*kenv
arnd      butterlp  arnd_, kfrq
a1        oscil     kamp, kfrq, ifn
aout      =         a1 + arnd
          zawm      aout, iz
          endin

; instr 94 - damper signal generator device
; Sends damping signal to other instruments.
; p4  : amps
; p5  : frq1
; p6  : frq2
; p7  : attack time
; p8  : attack amps
; p9  : sustain amps
; p10 : release time
; p11 : function for oscil
; p12 : output ch
          instr     94
kenv      linseg    0, p7, p8, (p3-p7-p10), p9, p10, 0
kamp      =         p4*kenv
ifrq1     =         p5
ifrq2     =         p6
kfrq      expseg    ifrq1, p3, ifrq2
ifn       =         p11
iz        =         p12
a1        oscil     kamp, kfrq, ifn
aout      =         a1
          zawm      aout, iz
          endin

; instr 95 - String resonator device
; String resonator array for high-pitched metallic reverberation
; (to be 'plugged in' between the excitation sender and resonator).
          instr     95
kenv      linseg    0, p7, p8, (p3-p7-p10), p9, p10, 0
kamp      =         p4*kenv
izin      =         p5
izout     =         p6
kfrq1     expon     p11, p3, p12
kfrq2     expon     p13, p3, p14
kfrq3     expon     p15, p3, p16
kfrq4     expon     p17, p3, p18
kfrq5     expon     p19, p3, p20
ifbk      =         p21
iloc      =         p22
azin      zar       izin
aout1     streson   azin, kfrq1, ifbk
aout2     streson   azin, kfrq2, ifbk
aout3     streson   azin, kfrq3, ifbk
aout4     streson   azin, kfrq4, ifbk
aout5     streson   azin, kfrq5, ifbk
aout      dcblock   (aout1 + aout2 + aout3 + aout4 + aout5)*.2*kamp
          outs      (iloc*aout)/32768, ((1 - iloc)*aout)/32768
          zawm      azin, izout
          zacl      izin, izin
          endin

; instr 97 - resonator / sound outputting device
; Receives signals and reverberates.
; Sends sound out to a file.
          instr     97                    ; (receiver)
izsig     =         p4                    ; zak channel space start number
izm       =         (p4 + 1)
izd       =         (p4 + 2)
ifreson1  =         p5                    ; reson center freq
ifreson2  =         p6
ifhi1     =         p7                    ; output highest corner freq
ifhi2     =         p8
iflo1     =         p9                    ; feedback lowpass freq
iflo2     =         p10
ibwc1     =         p11                   ; (scaling - range 0..1)
ibwc2     =         p12
id        =         p13                   ; delay array parameters variation ratio
ie1       =         p14                   ; (first exponential decay coefficient)
ifb1      =         p15                   ; feedback amp
ifb2      =         p16
iosc1     =         p17                   ; (fb) oscillation freq
iosc2     =         p18
iosc1v    =         p19                   ; (osc variation - range 0..1)
iosc2v    =         p20
iosc1o    =         p21                   ; output oscillation amp (range 0..1)
iosc2o    =         p22
i1        =         p23                   ; (first delay time)
im        =         p24                   ; (osc freq var "modulus")
ioloc     =         p25                   ; outs loc (left amp; right = 1 - left)

kfreson   line      ifreson1, p3, ifreson2
kfhi      line      ifhi1, p3, ifhi2
kflo      line      iflo1, p3, iflo2
kfbc_a    line      (ibwc1), p3, (ibwc2)
kfbc_b    line      (1 - ibwc1*.3), p3, (1 - ibwc2*.3)
kfbc_c    line      (1 - ibwc1*.6), p3, (1 - ibwc2*.6)
kfbc_d    line      (1 - ibwc1), p3, (1 - ibwc2)
kfb       line      ifb1, p3, ifb2
kosc      line      iosc1, p3, iosc2
koscv     line      iosc1v, p3, iosc2v
kosco     line      iosc1o, p3, iosc2o
azsig     zar       izsig
azm       zar       izm
azd       zar       izd
kdrms     rms       azd, 10               ; (10hz half-point for the damper input rms...modify this whenever required!)
kmix      =         1/(1 + kdrms*50)
kdamp     =         kmix                  ; (dynamic adjustment coefficient of the exponential decay)
ie2       =         (ie1/id < 1 ? ie1/id : 1) ; (exponential decays during the delay loop)
ie3       =         (ie2/id < 1 ? ie2/id : 1)
ie4       =         (ie3/id < 1 ? ie3/id : 1)
ie5       =         (ie4/id < 1 ? ie4/id : 1)
ie6       =         (ie5/id < 1 ? ie5/id : 1)
ie7       =         (ie6/id < 1 ? ie6/id : 1)
ie8       =         (ie7/id < 1 ? ie7/id : 1)
ie9       =         (ie8/id < 1 ? ie8/id : 1)
ie10      =         (ie9/id < 1 ? ie9/id : 1)
ie11      =         (ie10/id < 1 ? ie10/id : 1)
ie12      =         (ie11/id < 1 ? ie11/id : 1)
ie13      =         (ie12/id < 1 ? ie12/id : 1)
ie14      =         (ie13/id < 1 ? ie13/id : 1)
ie15      =         (ie14/id < 1 ? ie14/id : 1)
ie16      =         (ie15/id < 1 ? ie15/id : 1)
ie17      =         (ie16/id < 1 ? ie16/id : 1)
ie18      =         (ie17/id < 1 ? ie17/id : 1)
ie19      =         (ie18/id < 1 ? ie18/id : 1)
ie20      =         (ie19/id < 1 ? ie19/id : 1)
ie21      =         (ie20/id < 1 ? ie20/id : 1)
ie22      =         (ie21/id < 1 ? ie21/id : 1)
ie23      =         (ie22/id < 1 ? ie22/id : 1)
ie24      =         (ie23/id < 1 ? ie23/id : 1)
ie25      =         (ie24/id < 1 ? ie24/id : 1)
ie26      =         (ie25/id < 1 ? ie25/id : 1)
ie27      =         (ie26/id < 1 ? ie26/id : 1)
ie28      =         (ie27/id < 1 ? ie27/id : 1)
ie29      =         (ie28/id < 1 ? ie28/id : 1)
ie30      =         (ie29/id < 1 ? ie29/id : 1)
ie31      =         (ie30/id < 1 ? ie30/id : 1)
ie32      =         (ie31/id < 1 ? ie31/id : 1)
ie33      =         (ie32/id < 1 ? ie32/id : 1)
ie34      =         (ie33/id < 1 ? ie33/id : 1)
ie35      =         (ie34/id < 1 ? ie34/id : 1)
ie36      =         (ie35/id < 1 ? ie35/id : 1)
ie37      =         (ie36/id < 1 ? ie36/id : 1)
ie38      =         (ie37/id < 1 ? ie37/id : 1)
ie39      =         (ie38/id < 1 ? ie38/id : 1)
ie40      =         (ie39/id < 1 ? ie39/id : 1)
ie41      =         (ie40/id < 1 ? ie40/id : 1)
ie42      =         (ie41/id < 1 ? ie41/id : 1)
ie43      =         (ie42/id < 1 ? ie42/id : 1)
ie44      =         (ie43/id < 1 ? ie43/id : 1)
ie45      =         (ie44/id < 1 ? ie44/id : 1)
ie46      =         (ie45/id < 1 ? ie45/id : 1)
ie47      =         (ie46/id < 1 ? ie46/id : 1)
ie48      =         (ie47/id < 1 ? ie47/id : 1)
ie49      =         (ie48/id < 1 ? ie48/id : 1)
ie50      =         (ie49/id < 1 ? ie49/id : 1)
ie51      =         (ie50/id < 1 ? ie50/id : 1)
ie52      =         (ie51/id < 1 ? ie51/id : 1)
ie53      =         (ie52/id < 1 ? ie52/id : 1)
ie54      =         (ie53/id < 1 ? ie53/id : 1)
ie55      =         (ie54/id < 1 ? ie54/id : 1)
ie56      =         (ie55/id < 1 ? ie55/id : 1)
ie57      =         (ie56/id < 1 ? ie56/id : 1)
ie58      =         (ie57/id < 1 ? ie57/id : 1)
ie59      =         (ie58/id < 1 ? ie58/id : 1)
ie60      =         (ie59/id < 1 ? ie59/id : 1)
ie61      =         (ie60/id < 1 ? ie60/id : 1)
ie62      =         (ie61/id < 1 ? ie61/id : 1)
ie63      =         (ie62/id < 1 ? ie62/id : 1)
ie64      =         (ie63/id < 1 ? ie63/id : 1)
ie65      =         (ie64/id < 1 ? ie64/id : 1)
ie66      =         (ie65/id < 1 ? ie65/id : 1)
ie67      =         (ie66/id < 1 ? ie66/id : 1)
ie68      =         (ie67/id < 1 ? ie67/id : 1)
ie69      =         (ie68/id < 1 ? ie68/id : 1)
ie70      =         (ie69/id < 1 ? ie69/id : 1)
ie71      =         (ie70/id < 1 ? ie70/id : 1)
ie72      =         (ie71/id < 1 ? ie71/id : 1)
ie73      =         (ie72/id < 1 ? ie72/id : 1)
ie74      =         (ie73/id < 1 ? ie73/id : 1)
ie75      =         (ie74/id < 1 ? ie74/id : 1)
ie76      =         (ie75/id < 1 ? ie75/id : 1)
ie77      =         (ie76/id < 1 ? ie76/id : 1)
ie78      =         (ie77/id < 1 ? ie77/id : 1)
ie79      =         (ie78/id < 1 ? ie78/id : 1)
ie80      =         (ie79/id < 1 ? ie79/id : 1)
ie81      =         (ie80/id < 1 ? ie80/id : 1)
ie82      =         (ie81/id < 1 ? ie81/id : 1)
ie83      =         (ie82/id < 1 ? ie82/id : 1)
ie84      =         (ie83/id < 1 ? ie83/id : 1)
ie85      =         (ie84/id < 1 ? ie84/id : 1)
ie86      =         (ie85/id < 1 ? ie85/id : 1)
ie87      =         (ie86/id < 1 ? ie86/id : 1)
ie88      =         (ie87/id < 1 ? ie87/id : 1)
ie89      =         (ie88/id < 1 ? ie88/id : 1)
ie90      =         (ie89/id < 1 ? ie89/id : 1)
ie91      =         (ie90/id < 1 ? ie90/id : 1)
ie92      =         (ie91/id < 1 ? ie91/id : 1)
ie93      =         (ie92/id < 1 ? ie92/id : 1)
ie94      =         (ie93/id < 1 ? ie93/id : 1)
ie95      =         (ie94/id < 1 ? ie94/id : 1)
ie96      =         (ie95/id < 1 ? ie95/id : 1)
ie97      =         (ie96/id < 1 ? ie96/id : 1)
ie98      =         (ie97/id < 1 ? ie97/id : 1)
ie99      =         (ie98/id < 1 ? ie98/id : 1)
ie100     =         (ie99/id < 1 ? ie99/id : 1)

aout3     init      0
ain0      distort1  (azsig - aout3*kfb*ie1), 1, .8, .012, .012
ain01     =         (azm/32000)*ain0      ; (scm for "coloring")
ain       =         (ain0 + ain01)

i2        =         i1*id
i3        =         i2*id
i4        =         i3*id
i5        =         i4*id
i6        =         i5*id
i7        =         i6*id
i8        =         i7*id
i9        =         i8*id
i10       =         i9*id
i11       =         i10*id
i12       =         i11*id
i13       =         i12*id
i14       =         i13*id
i15       =         i14*id
i16       =         i15*id
i17       =         i16*id
i18       =         i17*id
i19       =         i18*id
i20       =         i19*id
i21       =         i20*id
i22       =         i21*id
i23       =         i22*id
i24       =         i23*id
i25       =         i24*id
i26       =         i25*id
i27       =         i26*id
i28       =         i27*id
i29       =         i28*id
i30       =         i29*id
i31       =         i30*id
i32       =         i31*id
i33       =         i32*id
i34       =         i33*id
i35       =         i34*id
i36       =         i35*id
i37       =         i36*id
i38       =         i37*id
i39       =         i38*id
i40       =         i39*id
i41       =         i40*id
i42       =         i41*id
i43       =         i42*id
i44       =         i43*id
i45       =         i44*id
i46       =         i45*id
i47       =         i46*id
i48       =         i47*id
i49       =         i48*id
i50       =         i49*id
i51       =         i50*id
i52       =         i51*id
i53       =         i52*id
i54       =         i53*id
i55       =         i54*id
i56       =         i55*id
i57       =         i56*id
i58       =         i57*id
i59       =         i58*id
i60       =         i59*id
i61       =         i60*id
i62       =         i61*id
i63       =         i62*id
i64       =         i63*id
i65       =         i64*id
i66       =         i65*id
i67       =         i66*id
i68       =         i67*id
i69       =         i68*id
i70       =         i69*id
i71       =         i70*id
i72       =         i71*id
i73       =         i72*id
i74       =         i73*id
i75       =         i74*id
i76       =         i75*id
i77       =         i76*id
i78       =         i77*id
i79       =         i78*id
i80       =         i79*id
i81       =         i80*id
i82       =         i81*id
i83       =         i82*id
i84       =         i83*id
i85       =         i84*id
i86       =         i85*id
i87       =         i86*id
i88       =         i87*id
i89       =         i88*id
i90       =         i89*id
i91       =         i90*id
i92       =         i91*id
i93       =         i92*id
i94       =         i93*id
i95       =         i94*id
i96       =         i95*id
i97       =         i96*id
i98       =         i97*id
i99       =         i98*id
i100      =         i99*id
a1        delay     ain, i1
a2        delay     a1*ie2*kdamp, i2
a3        delay     a2*ie3*kdamp, i3
a4        delay     a3*ie4*kdamp, i4
a5        delay     a4*ie5*kdamp, i5
a6        delay     a5*ie6*kdamp, i6
a7        delay     a6*ie7*kdamp, i7
a8        delay     a7*ie8*kdamp, i8
a9        delay     a8*ie9*kdamp, i9
a10       delay     a9*ie10*kdamp, i10
a11       delay     a10*ie11*kdamp, i11
a12       delay     a11*ie12*kdamp, i12
a13       delay     a12*ie13*kdamp, i13
a14       delay     a13*ie14*kdamp, i14
a15       delay     a14*ie15*kdamp, i15
a16       delay     a15*ie16*kdamp, i16
a17       delay     a16*ie17*kdamp, i17
a18       delay     a17*ie18*kdamp, i18
a19       delay     a18*ie19*kdamp, i19
a20       delay     a19*ie20*kdamp, i20
a21       delay     a20*ie21*kdamp, i21
a22       delay     a21*ie22*kdamp, i22
a23       delay     a22*ie23*kdamp, i23
a24       delay     a23*ie24*kdamp, i24
a25       delay     a24*ie25*kdamp, i25
a26       delay     a25*ie26*kdamp, i26
a27       delay     a26*ie27*kdamp, i27
a28       delay     a27*ie28*kdamp, i28
a29       delay     a28*ie29*kdamp, i29
a30       delay     a29*ie30*kdamp, i30
a31       delay     a30*ie31*kdamp, i31
a32       delay     a31*ie32*kdamp, i32
a33       delay     a32*ie33*kdamp, i33
a34       delay     a33*ie34*kdamp, i34
a35       delay     a34*ie35*kdamp, i35
a36       delay     a35*ie36*kdamp, i36
a37       delay     a36*ie37*kdamp, i37
a38       delay     a37*ie38*kdamp, i38
a39       delay     a38*ie39*kdamp, i39
a40       delay     a39*ie40*kdamp, i40
a41       delay     a40*ie41*kdamp, i41
a42       delay     a41*ie42*kdamp, i42
a43       delay     a42*ie43*kdamp, i43
a44       delay     a43*ie44*kdamp, i44
a45       delay     a44*ie45*kdamp, i45
a46       delay     a45*ie46*kdamp, i46
a47       delay     a46*ie47*kdamp, i47
a48       delay     a47*ie48*kdamp, i48
a49       delay     a48*ie49*kdamp, i49
a50       delay     a49*ie50*kdamp, i50
a51       delay     a50*ie51*kdamp, i51
a52       delay     a51*ie52*kdamp, i52
a53       delay     a52*ie53*kdamp, i53
a54       delay     a53*ie54*kdamp, i54
a55       delay     a54*ie55*kdamp, i55
a56       delay     a55*ie56*kdamp, i56
a57       delay     a56*ie57*kdamp, i57
a58       delay     a57*ie58*kdamp, i58
a59       delay     a58*ie59*kdamp, i59
a60       delay     a59*ie60*kdamp, i60
a61       delay     a60*ie61*kdamp, i61
a62       delay     a61*ie62*kdamp, i62
a63       delay     a62*ie63*kdamp, i63
a64       delay     a63*ie64*kdamp, i64
a65       delay     a64*ie65*kdamp, i65
a66       delay     a65*ie66*kdamp, i66
a67       delay     a66*ie67*kdamp, i67
a68       delay     a67*ie68*kdamp, i68
a69       delay     a68*ie69*kdamp, i69
a70       delay     a69*ie70*kdamp, i70
a71       delay     a70*ie71*kdamp, i71
a72       delay     a71*ie72*kdamp, i72
a73       delay     a72*ie73*kdamp, i73
a74       delay     a73*ie74*kdamp, i74
a75       delay     a74*ie75*kdamp, i75
a76       delay     a75*ie76*kdamp, i76
a77       delay     a76*ie77*kdamp, i77
a78       delay     a77*ie78*kdamp, i78
a79       delay     a78*ie79*kdamp, i79
a80       delay     a79*ie80*kdamp, i80
a81       delay     a80*ie81*kdamp, i81
a82       delay     a81*ie82*kdamp, i82
a83       delay     a82*ie83*kdamp, i83
a84       delay     a83*ie84*kdamp, i84
a85       delay     a84*ie85*kdamp, i85
a86       delay     a85*ie86*kdamp, i86
a87       delay     a86*ie87*kdamp, i87
a88       delay     a87*ie88*kdamp, i88
a89       delay     a88*ie89*kdamp, i89
a90       delay     a89*ie90*kdamp, i90
a91       delay     a90*ie91*kdamp, i91
a92       delay     a91*ie92*kdamp, i92
a93       delay     a92*ie93*kdamp, i93
a94       delay     a93*ie94*kdamp, i94
a95       delay     a94*ie95*kdamp, i95
a96       delay     a95*ie96*kdamp, i96
a97       delay     a96*ie97*kdamp, i97
a98       delay     a97*ie98*kdamp, i98
a99       delay     a98*ie99*kdamp, i99
a100      delay     a99*ie100*kdamp, i100
kosc2     =         (kosc + koscv)%im
kosc3     =         (kosc2 + koscv)%im
kosc4     =         (kosc3 + koscv)%im
kosc5     =         (kosc4 + koscv)%im
kosc6     =         (kosc5 + koscv)%im
kosc7     =         (kosc6 + koscv)%im
kosc8     =         (kosc7 + koscv)%im
kosc9     =         (kosc8 + koscv)%im
kosc10    =         (kosc9 + koscv)%im
kosc11    =         (kosc10 + koscv)%im
kosc12    =         (kosc11 + koscv)%im
kosc13    =         (kosc12 + koscv)%im
kosc14    =         (kosc13 + koscv)%im
kosc15    =         (kosc14 + koscv)%im
kosc16    =         (kosc15 + koscv)%im
kosc17    =         (kosc16 + koscv)%im
kosc18    =         (kosc17 + koscv)%im
kosc19    =         (kosc18 + koscv)%im
kosc20    =         (kosc19 + koscv)%im
kosc21    =         (kosc20 + koscv)%im
kosc22    =         (kosc21 + koscv)%im
kosc23    =         (kosc22 + koscv)%im
kosc24    =         (kosc23 + koscv)%im
kosc25    =         (kosc24 + koscv)%im
kosc26    =         (kosc25 + koscv)%im
kosc27    =         (kosc26 + koscv)%im
kosc28    =         (kosc27 + koscv)%im
kosc29    =         (kosc28 + koscv)%im
kosc30    =         (kosc29 + koscv)%im
kosc31    =         (kosc30 + koscv)%im
kosc32    =         (kosc31 + koscv)%im
kosc33    =         (kosc32 + koscv)%im
kosc34    =         (kosc33 + koscv)%im
kosc35    =         (kosc34 + koscv)%im
kosc36    =         (kosc35 + koscv)%im
kosc37    =         (kosc36 + koscv)%im
kosc38    =         (kosc37 + koscv)%im
kosc39    =         (kosc38 + koscv)%im
kosc40    =         (kosc39 + koscv)%im
kosc41    =         (kosc40 + koscv)%im
kosc42    =         (kosc41 + koscv)%im
kosc43    =         (kosc42 + koscv)%im
kosc44    =         (kosc43 + koscv)%im
kosc45    =         (kosc44 + koscv)%im
kosc46    =         (kosc45 + koscv)%im
kosc47    =         (kosc46 + koscv)%im
kosc48    =         (kosc47 + koscv)%im
kosc49    =         (kosc48 + koscv)%im
kosc50    =         (kosc49 + koscv)%im
kosc51    =         (kosc50 + koscv)%im
kosc52    =         (kosc51 + koscv)%im
kosc53    =         (kosc52 + koscv)%im
kosc54    =         (kosc53 + koscv)%im
kosc55    =         (kosc54 + koscv)%im
kosc56    =         (kosc55 + koscv)%im
kosc57    =         (kosc56 + koscv)%im
kosc58    =         (kosc57 + koscv)%im
kosc59    =         (kosc58 + koscv)%im
kosc60    =         (kosc59 + koscv)%im
kosc61    =         (kosc60 + koscv)%im
kosc62    =         (kosc61 + koscv)%im
kosc63    =         (kosc62 + koscv)%im
kosc64    =         (kosc63 + koscv)%im
kosc65    =         (kosc64 + koscv)%im
kosc66    =         (kosc65 + koscv)%im
kosc67    =         (kosc66 + koscv)%im
kosc68    =         (kosc67 + koscv)%im
kosc69    =         (kosc68 + koscv)%im
kosc70    =         (kosc69 + koscv)%im
kosc71    =         (kosc70 + koscv)%im
kosc72    =         (kosc71 + koscv)%im
kosc73    =         (kosc72 + koscv)%im
kosc74    =         (kosc73 + koscv)%im
kosc75    =         (kosc74 + koscv)%im
kosc76    =         (kosc75 + koscv)%im
kosc77    =         (kosc76 + koscv)%im
kosc78    =         (kosc77 + koscv)%im
kosc79    =         (kosc78 + koscv)%im
kosc80    =         (kosc79 + koscv)%im
kosc81    =         (kosc80 + koscv)%im
kosc82    =         (kosc81 + koscv)%im
kosc83    =         (kosc82 + koscv)%im
kosc84    =         (kosc83 + koscv)%im
kosc85    =         (kosc84 + koscv)%im
kosc86    =         (kosc85 + koscv)%im
kosc87    =         (kosc86 + koscv)%im
kosc88    =         (kosc87 + koscv)%im
kosc89    =         (kosc88 + koscv)%im
kosc90    =         (kosc89 + koscv)%im
kosc91    =         (kosc90 + koscv)%im
kosc92    =         (kosc91 + koscv)%im
kosc93    =         (kosc92 + koscv)%im
kosc94    =         (kosc93 + koscv)%im
kosc95    =         (kosc94 + koscv)%im
kosc96    =         (kosc95 + koscv)%im
kosc97    =         (kosc96 + koscv)%im
kosc98    =         (kosc97 + koscv)%im
kosc99    =         (kosc98 + koscv)%im
kosc100   =         (kosc99 + koscv)%im
ae1       oscil     1.0, kosc, 1
ae2       oscil     1.0, kosc2, 1
ae3       oscil     1.0, kosc3, 1
ae4       oscil     1.0, kosc4, 1
ae5       oscil     1.0, kosc5, 1
ae6       oscil     1.0, kosc6, 1
ae7       oscil     1.0, kosc7, 1
ae8       oscil     1.0, kosc8, 1
ae9       oscil     1.0, kosc9, 1
ae10      oscil     1.0, kosc10, 1
ae11      oscil     1.0, kosc11, 1
ae12      oscil     1.0, kosc12, 1
ae13      oscil     1.0, kosc13, 1
ae14      oscil     1.0, kosc14, 1
ae15      oscil     1.0, kosc15, 1
ae16      oscil     1.0, kosc16, 1
ae17      oscil     1.0, kosc17, 1
ae18      oscil     1.0, kosc18, 1
ae19      oscil     1.0, kosc19, 1
ae20      oscil     1.0, kosc20, 1
ae21      oscil     1.0, kosc21, 1
ae22      oscil     1.0, kosc22, 1
ae23      oscil     1.0, kosc23, 1
ae24      oscil     1.0, kosc24, 1
ae25      oscil     1.0, kosc25, 1
ae26      oscil     1.0, kosc26, 1
ae27      oscil     1.0, kosc27, 1
ae28      oscil     1.0, kosc28, 1
ae29      oscil     1.0, kosc29, 1
ae30      oscil     1.0, kosc30, 1
ae31      oscil     1.0, kosc31, 1
ae32      oscil     1.0, kosc32, 1
ae33      oscil     1.0, kosc33, 1
ae34      oscil     1.0, kosc34, 1
ae35      oscil     1.0, kosc35, 1
ae36      oscil     1.0, kosc36, 1
ae37      oscil     1.0, kosc37, 1
ae38      oscil     1.0, kosc38, 1
ae39      oscil     1.0, kosc39, 1
ae40      oscil     1.0, kosc40, 1
ae41      oscil     1.0, kosc41, 1
ae42      oscil     1.0, kosc42, 1
ae43      oscil     1.0, kosc43, 1
ae44      oscil     1.0, kosc44, 1
ae45      oscil     1.0, kosc45, 1
ae46      oscil     1.0, kosc46, 1
ae47      oscil     1.0, kosc47, 1
ae48      oscil     1.0, kosc48, 1
ae49      oscil     1.0, kosc49, 1
ae50      oscil     1.0, kosc50, 1
ae51      oscil     1.0, kosc51, 1
ae52      oscil     1.0, kosc52, 1
ae53      oscil     1.0, kosc53, 1
ae54      oscil     1.0, kosc54, 1
ae55      oscil     1.0, kosc55, 1
ae56      oscil     1.0, kosc56, 1
ae57      oscil     1.0, kosc57, 1
ae58      oscil     1.0, kosc58, 1
ae59      oscil     1.0, kosc59, 1
ae60      oscil     1.0, kosc60, 1
ae61      oscil     1.0, kosc61, 1
ae62      oscil     1.0, kosc62, 1
ae63      oscil     1.0, kosc63, 1
ae64      oscil     1.0, kosc64, 1
ae65      oscil     1.0, kosc65, 1
ae66      oscil     1.0, kosc66, 1
ae67      oscil     1.0, kosc67, 1
ae68      oscil     1.0, kosc68, 1
ae69      oscil     1.0, kosc69, 1
ae70      oscil     1.0, kosc70, 1
ae71      oscil     1.0, kosc71, 1
ae72      oscil     1.0, kosc72, 1
ae73      oscil     1.0, kosc73, 1
ae74      oscil     1.0, kosc74, 1
ae75      oscil     1.0, kosc75, 1
ae76      oscil     1.0, kosc76, 1
ae77      oscil     1.0, kosc77, 1
ae78      oscil     1.0, kosc78, 1
ae79      oscil     1.0, kosc79, 1
ae80      oscil     1.0, kosc80, 1
ae81      oscil     1.0, kosc81, 1
ae82      oscil     1.0, kosc82, 1
ae83      oscil     1.0, kosc83, 1
ae84      oscil     1.0, kosc84, 1
ae85      oscil     1.0, kosc85, 1
ae86      oscil     1.0, kosc86, 1
ae87      oscil     1.0, kosc87, 1
ae88      oscil     1.0, kosc88, 1
ae89      oscil     1.0, kosc89, 1
ae90      oscil     1.0, kosc90, 1
ae91      oscil     1.0, kosc91, 1
ae92      oscil     1.0, kosc92, 1
ae93      oscil     1.0, kosc93, 1
ae94      oscil     1.0, kosc94, 1
ae95      oscil     1.0, kosc95, 1
ae96      oscil     1.0, kosc96, 1
ae97      oscil     1.0, kosc97, 1
ae98      oscil     1.0, kosc98, 1
ae99      oscil     1.0, kosc99, 1
ae100     oscil     1.0, kosc100, 1
aout0_    =         (a1+a2-a3-a4+a5+a6-a7-a8+a9+a10-a11-a12+a13+a14-a15-a16+a17+a18-a19-a20+a21+a22-a23-a24+a25+a26-a27-a28+a29+a30  -a31-a32+a33+a34-a35-a36+a37+a38-a39-a40+a41+a42-a43-a44+a45+a46-a47-a48+a49+a50  -a51-a52+a53+a54-a55-a56+a57+a58-a59-a60+a61+a62-a63-a64+a65+a66-a67-a68+a69+a70  -a71-a72+a73+a74-a75-a76+a77+a78-a79-a80+a81+a82-a83-a84+a85+a86-a87-a88+a89+a90  -a91-a92+a93+a94-a95-a96+a97+a98-a99-a100  )*kdamp
aout0a    =         (a1*ae1 + a2*ae2 - a3*ae3 - a4*ae4 + a5*ae5 + a6*ae6 - a7*ae7 - a8*ae8 + a9*ae9 + a10*ae10  -a11*ae11 - a12*ae12 + a13*ae13 + a14*ae14 - a15*ae15 - a16*ae16 + a17*ae17 + a18*ae18 - a19*ae19 - a20*ae20  +a21*ae21 + a22*ae22 - a23*ae23 - a24*ae24 + a25*ae25 + a26*ae26 - a27*ae27 - a28*ae28 + a29*ae29 + a30*ae30  -a31*ae31 - a32*ae32 + a33*ae33 + a34*ae34 - a35*ae35 - a36*ae36 + a37*ae37 + a38*ae38 - a39*ae39 - a40*ae40  +a41*ae41 + a42*ae42 - a43*ae43 - a44*ae44 + a45*ae45 + a46*ae46 - a47*ae47 - a48*ae48 + a49*ae49 + a50*ae50  -a51*ae51 - a52*ae52 + a53*ae53 + a54*ae54 - a55*ae55 - a56*ae56 + a57*ae57 + a58*ae58 - a59*ae59 - a60*ae60)
aout0b    =         (a61*ae61 + a62*ae62 - a63*ae63 - a64*ae64 + a65*ae65 + a66*ae66 - a67*ae67 - a68*ae68 + a69*ae69 + a70*ae70  -a71*ae71 - a72*ae72 + a73*ae73 + a74*ae74 - a75*ae75 - a76*ae76 + a77*ae77 + a78*ae78 - a79*ae79 - a80*ae80  +a81*ae81 + a82*ae82 - a83*ae83 - a84*ae84 + a85*ae85 + a86*ae86 - a87*ae87 - a88*ae88 + a89*ae89 + a90*ae90  -a91*ae91 - a92*ae92 + a93*ae93 + a94*ae94 - a95*ae95 - a96*ae96 + a97*ae97 + a98*ae98 - a99*ae99 - a100*ae100  )
aout0     =         (aout0_*(1 - kosco) + (aout0a + aout0b)*kdamp*kosco)
aout0fb   =         ((aout0a + aout0b)*kdamp*koscv + aout0_*(1 - koscv))

aout1a    reson     aout0, (kfreson + kfhi*.2), kfhi, 1
aout1b    reson     aout0, (kfreson + kfhi*.133), (kfhi*.6), 1
aout1c    reson     aout0, (kfreson + kfhi*.067), (kfhi*.3), 1
aout1d    butterlp  aout0, kfhi/2
aout1     =         (aout1a*kfbc_a + aout1b*kfbc_b + aout1c*kfbc_b + aout1d*kfbc_d)
aout2     butterlp  aout0fb, kflo
aout3     dcblock   aout2

aout4     =         (aout1*kmix + aout2*(1 - kmix)) ; (output shaping section, NOT fed back)
aout      distort1  aout4, 1, 1, .012, .012

          outs      (aout*ioloc)/32768, (aout*(1 - ioloc))/32768

          zacl      izsig, izd
          endin
</CsInstruments>
<CsScore>
; TuningIn__02_FRAGMENT.sco (part of the large computer-generated original score).
; By Kari Vakeva, 2002 (c)

f 1 0 32768 10 1
f 2 0 32768 10 1 1 1 1 1 1 1 1
f 3 0 32768 10 1.05 .4 .03 .3 .03 .2 .03 .2 .02 .1 .02 .1
f 4 0 32768 10 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1 1

f 11 0 131072 1 "ding.wav" 0 0 1  ; ifna soundfile
f 12 0 524288 1 "dings.wav" 0 0 1  ; ifna soundfile
f 13 0 262144 1 "bows.wav" 0 0 1  ; ifna soundfile
f 14 0 2097152 1 "cmplxAms.wav" 0 0 1  ; ifna soundfile
f 15 0 262144 1 "excessSnds.wav" 0 0 1  ; ifna soundfile
f 16 0 262144 1 "manySounds.wav" 0 0 1  ; ifna soundfile
f 17 0 262144 1 "nonHarms.wav" 0 0 1  ; ifna soundfile

f 20 0 32768 19 .5 .5 270 .5  ; fog envelope

; (foreground)
i 92 0.800000 2.138627 4.096485 42.549555 42.508327 0.006696 1.000000 0.000000 0.248221 1 51
    37.462161
i 90 0.678050 5.000000 45.000000 91.000000 25.000000 1.100000 1.150000 60.000000 1 1 1 0.000001 51
i 93 0.833121 2.266947 8.000000 114.648990 860.448172 0.112013 0.360356 0.691340 0.152148 1 2
    8.000000
i 91 0.801911 3.967127 8.000000 1.484095 14.208239 0.017472 1.000000 0.000054 1.220816 2 338.638617
    267.027219 0.889174 0.546975 0.217254 0.105739 30.962893 30.587521 0.002420 0.003569 0.025330
    0.032804 0.008245 0.003345 12 20
i 92 5.080653 2.114112 4.009446 226.464140 226.456889 0.001252 1.000000 0.000000 0.229037 3 51
    10.276814
i 90 5.020004 2.430032 96.076277 69.842137 9.680589 0.622347 2.903273 32.819863 1 1 1 0.000001 51
i 93 5.081207 2.183423 23.663022 85.760933 360.497683 0.135817 0.831175 0.172363 0.488254 2 2
    56604.212922
i 91 5.122095 1.441277 326.770198 0.948509 0.829811 0.001341 1.000000 0.000036 0.243450 2 490.091127
    123.956313 0.549142 0.576974 0.124507 0.026351 14.219171 27.940081 0.001939 0.005253 0.025139
    0.014636 0.011036 0.004201 14 20
i 92 8.653949 6.271523 5.358323 86.334512 86.210952 0.003707 1.000000 0.000000 0.484129 3 51
    12.221606
i 90 8.595690 2.307606 10.156659 30.437245 16.380977 1.882437 6.122834 13.703363 1 1 1 0.000001 51
i 93 8.654081 2.717241 27.111995 302.633849 799.244021 0.116260 0.624470 0.412323 0.956308 3 2
    5009.623241
i 91 8.814255 1.404436 43.827177 1.500163 1.704045 0.001492 1.000000 0.000002 0.261085 2 365.996892
    375.621739 0.595468 0.573617 0.111975 0.011161 18.304010 17.016149 0.000961 0.002528 0.028642
    0.022998 0.025539 0.004218 12 20
i 92 12.451474 2.096269 4.306249 24.392479 24.414194 0.003049 1.000000 0.000000 0.383234 2 51
    23.776712
i 90 12.425818 1.639684 6.147492 25.547034 26.404322 0.300015 6.395208 30.507206 1 1 1 0.000001 51
i 93 12.498516 1.135441 2279.977519 183.186291 210.439128 0.196098 0.326454 0.680135 0.218363 1 2
    129438.783683
i 91 12.503930 3.513472 40.074956 1.957894 4.416266 0.002375 1.000000 0.000191 0.863258 2 399.336744
    343.030208 0.904768 0.003143 0.003272 0.046322 36.468347 20.914829 0.004198 0.003827 0.031762
    0.015205 0.015682 0.007465 12 20
i 92 16.210941 2.727179 4.032016 516.235490 515.877666 0.005007 1.000000 0.000000 0.312287 1 51
    28.124373
i 90 16.192823 5.905784 2.316653 58.714039 29.648237 1.541672 4.407843 47.882347 1 1 1 0.000001 51
i 93 16.213907 1.044932 213.104657 1315.480594 108.850766 0.141842 0.736969 0.330040 0.110243 1 2
    179524.236744
i 91 16.223415 1.284246 624.416853 0.621495 0.532658 0.001053 1.000000 0.000196 0.211830 2
    207.528006 175.707543 0.393561 0.126223 0.095873 0.053966 0.447906 11.738054 0.002327 0.002697
    0.035479 0.029982 0.027428 0.019811 12 20
i 92 19.696004 1.526292 5.312406 587.116336 586.888558 0.006108 1.000000 0.000000 0.406834 3 51
    11.610452
i 90 19.679895 10.370778 37.912814 41.899820 9.609024 2.074517 2.561257 26.290224 1 1 1 0.000001 51
i 93 19.697196 3.837447 196.222661 307.146869 202.699026 0.268262 0.192767 0.816127 0.285259 1 2
    841875.654453
i 91 19.707360 2.807631 93.931338 1.556233 1.420318 0.001707 1.000000 0.000005 0.191938 2 229.239393
    190.485354 0.520790 0.115511 0.036476 0.419472 47.294622 41.351234 0.003384 0.001741 0.036237
    0.041224 0.031066 0.020985 11 20
i 92 23.331705 1.668155 4.885125 28.460520 28.413783 0.001027 1.000000 0.000000 0.522238 1 51
    43.622410
i 90 23.329608 1.512127 1.009216 80.027838 29.294685 1.687732 7.365071 17.861751 1 1 1 0.000001 51
i 93 23.352775 5.026908 414.493675 80.214843 82.127333 0.107291 0.353405 0.672510 0.533181 2 2
    360051.456262
i 91 23.408734 2.464172 233.262918 0.885572 1.081774 0.001142 1.000000 0.000002 0.245791 2
    312.679952 213.148624 0.175021 0.018494 0.028000 0.061954 47.618113 37.878281 0.004443 0.000710
    0.036748 0.030570 0.018576 0.024284 17 20
i 92 27.271093 4.712326 4.196619 37.713429 37.652339 0.001722 1.000000 0.000000 0.563119 1 51
    32.656424
i 90 27.248211 2.911507 1.834254 65.677035 32.564236 0.799534 2.590737 54.252682 1 1 1 0.000001 51
i 93 27.276250 1.384225 467.341699 131.501659 673.259527 0.112830 0.008805 0.992671 0.534620 1 2
    269478.120631
i 91 27.280484 1.651809 43.481760 2.545627 2.528506 0.003437 1.000000 0.002310 0.114770 2 456.914910
    250.905802 0.603006 0.597482 0.014879 0.002351 3.090768 44.480858 0.005605 0.002651 0.023447
    0.040075 0.016488 0.006329 16 20
i 92 29.847615 1.576316 12.647186 93.459487 93.314055 0.002616 1.000000 0.000000 0.293274 3 51
    38.505878
i 90 29.831077 4.593175 1.006347 66.438765 5.097237 0.111780 2.775311 8.376745 1 1 1 0.000001 51
i 93 29.962787 1.094722 3914.884781 161.683327 85.587855 0.108675 0.541147 0.464224 0.193353 2 2
    401352.039607
i 91 29.854393 1.014773 41.103302 0.606793 2.604026 0.001658 1.000000 0.000004 0.222792 2 219.541950
    278.943569 0.535103 0.577859 0.127522 0.041114 45.982346 1.972282 0.000838 0.004517 0.036818
    0.026192 0.033919 0.007188 12 20
i 92 34.454371 1.592325 8.856218 88.939489 89.053409 0.006216 1.000000 0.000000 0.369895 2 51
    25.506963
i 90 34.447408 2.981155 1.088970 67.420225 1.729419 1.174601 6.165346 61.875478 1 1 1 0.000001 51
i 93 34.467787 1.326073 68.840172 403.789259 1046.202864 0.150893 0.220236 0.837941 0.171066 4 2
    278889.143438
i 91 34.460400 1.008206 283.710689 0.483253 0.495705 0.001285 1.000000 0.000001 0.285124 2
    362.258921 354.241487 0.164492 0.335668 0.000080 0.292843 48.564172 1.856313 0.002695 0.001149
    0.040878 0.036338 0.005056 0.007762 16 20
i 92 37.053595 1.920495 6.149694 212.540782 212.389807 0.001062 1.000000 0.000000 0.688520 1 51
    12.778255
i 90 37.024179 2.696704 1.128595 71.419309 19.353587 1.423812 5.700495 40.189970 1 1 1 0.000001 51
i 93 37.096834 2.566070 124.506805 440.919308 492.957294 0.104199 0.965137 0.597844 0.218890 3 2
    78733.057799
i 91 37.081970 3.726591 41.383718 3.900937 4.360448 0.004567 1.000000 0.000004 1.189327 2 317.617961
    280.401293 0.136049 0.555825 1.101935 0.110393 25.196509 11.336742 0.005430 0.004027 0.038045
    0.049297 0.018776 0.013554 11 20

i 92 1.506828  1.960874 121.028915 215.430203 215.234158 0.001987 0.627571 0.046431 0.025932 1 4
    33.196426
i 92 6.324136  2.715720 11.281906  323.619240 323.898984 0.014865 0.905310 0.020911 0.010210 3 4
    16.994216
i 92 9.741995  1.118929 91.754673  749.717170 748.319414 0.002188 0.263644 0.008280 0.271850 1 4
    26.743356
i 92 13.081965 1.247757 15.567557  98.938686  99.000116  0.011557 0.912424 0.256415 0.120345 2 4
    30.289186
i 92 16.597498 2.095422 253.899840 430.075063 429.845702 0.004640 0.699753 0.147925 0.382614 2 4
    38.878457
i 92 20.546217 2.427092 12.104167  786.307594 787.218432 0.022470 0.158311 0.002541 0.386887 2 4
    39.352433
i 92 23.778859 3.152967 46.840373  302.597336 302.961857 0.147782 0.208959 0.399881 0.247465 2 4
    34.389407
i 92 26.827154 1.494415 224.314101 126.940877 126.702878 0.003403 0.403090 0.071137 0.103475 1 4
    20.921308
i 92 31.241545 2.573254 321.129148 384.514544 384.139235 0.001425 0.732822 0.051833 0.343402 1 4
    17.631860
i 92 33.998034 1.291739 6.826732   159.814125 160.056547 0.001462 0.992653 0.003319 0.161429 2 4
    28.507756
i 92 38.448433 5.715916 31.702686  380.531700 381.232862 0.003815 0.955244 0.126541 0.289660 3 4
    25.118972

i 92 3.006967  3.957330 8.897472   20.214611 20.163689 0.024024 0.709256 0.006230 0.730831 3 7
    33.628516
i 92 6.875711  2.367554 34.371995  20.000197 20.049226 0.011778 0.236864 0.140131 0.073355 3 7
    29.512243
i 92 9.921525  2.496278 11.590570  20.333760 20.388237 0.008639 0.800554 0.030904 0.040464 4 7
    24.254290
i 92 14.131836 1.013608 3.028724   30.827419 30.882639 0.017329 0.912946 0.188602 0.042306 1 7
    25.323642
i 92 17.006236 3.742246 16.191649  20.824615 20.835894 0.016464 0.765589 0.010094 0.215873 4 7
    20.402608
i 92 20.921438 1.217497 209.511404 20.369094 20.331172 0.001118 0.959693 0.047024 0.032826 1 7
    37.739296
i 92 24.618767 4.778621 50.305540  23.799403 23.745595 0.022684 0.449453 0.050450 0.307958 4 7
    15.249027
i 92 27.537007 2.892098 65.172226  20.260026 20.316333 0.014781 0.898031 0.093357 0.415295 3 7
    18.363698
i 92 31.099358 1.231005 106.728698 36.260175 36.168278 0.006966 0.345823 0.024013 0.132859 1 7
    26.638359

i 92 4.032698  1.048899 4.051673   161.294806 161.422918 0.002853 0.545447 0.160389 0.257967 3 10
    38.278992
i 92 7.374850  5.252125 102.859461 29.878282  29.898421  0.064796 0.780861 0.000242 0.316161 2 10
    33.455616
i 92 10.988820 1.627951 28.227547  23.790862  23.800875  0.031289 0.110575 0.002371 0.107556 1 10
    25.059401
i 92 14.050822 2.271998 33.588191  161.497071 161.293552 0.029370 0.290918 0.079028 0.091876 3 10
    34.930064
i 92 17.815013 1.726403 7.597391   51.796089  51.765322  0.018573 0.777894 0.276339 0.123321 3 10
    18.829724
i 92 21.647288 1.958564 25.188326  184.251725 184.347266 0.002613 0.765809 0.042228 0.063959 3 10
    37.150587
i 92 24.814565 1.105252 16.621661  77.617391  77.809628  0.005820 0.274136 0.113323 0.031580 1 10
    17.025161
i 92 28.570809 1.380762 33.379233  91.892738  91.747026  0.003343 0.726175 0.070136 0.038457 3 10
    40.646429
i 92 31.572889 3.112602 295.154247 21.251274  21.260728  0.035484 0.810112 0.004487 0.660074 2 10
    24.530158
i 92 35.559829 1.710754 446.889187 30.763997  30.780865  0.073783 0.290121 0.032380 0.426488 3 10
    17.353505
i 92 38.723197 1.598659 182.655307 125.617715 125.855902 0.055623 0.853921 0.038489 0.024664 2 10
    22.901715
i 92 42.575424 1.447218 943.917172 26.674881  26.687683  0.012680 0.256365 0.191172 0.168291 4 10
    25.777155
i 92 46.169718 1.213988 24.360837  89.899792  89.784442  0.002791 0.560801 0.043166 0.012675 3 10
    21.896329

; (background notes)

; P1 p2   p3     p4    p5     p6     p7    p8      p9      p10    p11    p12   p13   p14  p15  p16  p17  p18   p19   p20  p21  p22  p23  p24  p25  p26  p27
;                amp   trans1 trans2 ta    aa      as      tr     zch    dens1 dens2 phs1 phs2 oct1 oct2 band1 band2 ris1 ris2 dur1 dur2 dec1 dec2 ifna ifnb

i 91 30.850358 4.490515 1.012151 28.945732 1.087299 0.001200 1.000000 0.000029 1.203414 51
    402.760816 215.724862 0.238956 0.496132 0.578591 0.139215 19.314157 43.382209 0.004036 0.000933
    0.029717 0.013560 0.023941 0.009400 11 20
i 91 5.631230 1.116886 1.004999 9.940129 27.238600 0.001132 1.000000 0.000009 0.370716 51 388.627111
    309.741881 0.960647 0.000641 0.271739 0.033138 5.185831 48.559594 0.004768 0.003512 0.014065
    0.039203 0.007619 0.006643 12 20
i 91 30.544524 1.579322 1.002014 7.024260 14.514942 0.001533 1.000000 0.000271 0.208413 51
    320.923654 378.972764 0.431922 0.871717 0.127500 0.001098 45.312475 2.874090 0.002971 0.004700
    0.023570 0.045325 0.012578 0.019975 11 20
i 91 9.225575 1.627004 1.008869 1.086658 33.665338 0.002595 1.000000 0.000010 0.365246 51 391.547738
    331.336865 0.381140 0.675822 0.094442 0.002334 22.950382 17.948475 0.004237 0.002978 0.028426
    0.020143 0.007522 0.016907 11 20
i 91 6.700644 1.001112 1.033398 31.246831 5.616000 0.001188 1.000000 0.000589 0.431947 51 62.335399
    311.738220 0.853834 0.941939 0.020211 0.673633 1.838002 28.423792 0.002919 0.003561 0.044975
    0.030005 0.031402 0.001595 12 20
i 91 5.097300 1.036483 1.035604 7.247290 28.745818 0.003299 1.000000 0.000072 0.331521 51 342.997440
    403.057357 0.318486 0.218997 0.024347 0.012951 3.064828 30.096181 0.005059 0.001470 0.017123
    0.030128 0.009931 0.004890 12 20
i 91 26.681352 1.014056 1.000975 27.902457 15.898611 0.001349 1.000000 0.000001 0.316010 51
    365.041914 291.515416 0.813550 0.010590 0.002623 0.037822 1.180339 10.325069 0.003647 0.002646
    0.024402 0.015410 0.017826 0.009955 12 20
i 91 2.942510 1.659676 1.025411 17.987322 14.952441 0.001022 1.000000 0.000010 0.536333 51
    453.014119 143.544671 0.728862 0.804730 0.005360 0.060221 44.235188 6.672060 0.005401 0.005481
    0.040424 0.040075 0.007051 0.013162 12 20
i 91 13.113759 2.221907 1.057555 3.380488 13.858547 0.006551 1.000000 0.000217 0.481060 51
    358.535586 302.329204 0.315923 0.918776 0.336805 0.006116 27.430430 4.697543 0.000801 0.002579
    0.045472 0.014896 0.005631 0.007752 12 20
i 91 37.228070 1.625418 1.008095 4.229933 21.236055 0.002623 1.000000 0.000001 0.449547 51
    444.396899 338.887970 0.229587 0.540841 0.006283 0.096541 10.514281 11.413037 0.002524 0.004615
    0.021670 0.017222 0.012896 0.002716 11 20
i 91 32.686638 1.394914 1.005797 3.866552 11.954155 0.007312 1.000000 0.000461 0.182416 51
    261.356262 335.869022 0.532662 0.708507 0.014982 0.000077 18.760255 3.377637 0.001359 0.004529
    0.013048 0.045101 0.008156 0.001937 11 20
i 91 0.635639 2.195881 1.024934 11.742198 24.537122 0.001910 1.000000 0.000155 0.566484 51
    359.366423 265.944149 0.080171 0.405646 0.085838 0.648258 31.458811 8.283412 0.004203 0.001400
    0.038074 0.041377 0.017738 0.004389 12 20
i 91 15.615468 1.123538 1.000987 18.759684 32.138626 0.002364 1.000000 0.000009 0.469581 51
    443.623418 65.192206 0.144167 0.583200 0.118950 0.004566 38.929627 4.862340 0.005032 0.003017
    0.016702 0.025626 0.008992 0.022325 12 20
i 91 2.098159 2.445567 1.014847 9.086320 10.260394 0.002093 1.000000 0.000074 0.701549 51 138.729543
    199.066230 0.467994 0.442451 0.000206 0.000016 8.924291 41.487039 0.001341 0.003360 0.038064
    0.036442 0.002602 0.020402 12 20
i 91 5.041468 1.376281 1.015528 17.644857 29.249319 0.002332 1.000000 0.000005 0.526902 51
    187.896618 72.459988 0.500862 0.105837 0.031525 0.003125 16.828463 14.339717 0.005076 0.001703
    0.017056 0.016701 0.007739 0.014860 11 20
i 91 19.066676 1.702014 1.006875 16.860881 13.007815 0.001054 1.000000 0.000032 0.316200 51
    139.143751 185.711769 0.372442 0.135164 0.295429 0.001703 9.711656 34.072681 0.003606 0.000867
    0.048484 0.031917 0.022512 0.019515 12 20
i 91 13.803932 1.062521 1.003561 8.386918 17.639583 0.004909 1.000000 0.000010 0.341866 51
    400.706068 186.923619 0.513924 0.103548 0.228629 0.011131 34.074207 29.742171 0.003682 0.001095
    0.029163 0.020081 0.024564 0.008137 12 20
i 91 12.637872 1.272948 1.036277 2.087617 21.522005 0.001008 1.000000 0.000234 0.437407 51
    194.217425 102.278125 0.632822 0.842481 0.024959 0.094478 40.486047 0.611177 0.003076 0.002894
    0.019840 0.046439 0.010653 0.003132 12 20
i 91 23.280459 1.263767 1.000025 8.416038 3.263597 0.006900 1.000000 0.000026 0.311621 51 370.141176
    393.050679 0.258671 0.053895 0.048204 0.003800 23.426463 20.344141 0.005057 0.002847 0.049031
    0.045820 0.013874 0.025327 12 20
i 91 12.570778 4.127662 1.023563 26.329044 29.036552 0.001002 1.000000 0.000085 1.076673 51
    451.953708 114.420460 0.365484 0.395300 0.232373 0.084282 18.613768 22.091299 0.005087 0.000848
    0.028672 0.014341 0.021787 0.013271 12 20
i 91 16.515478 1.368173 1.007213 23.201099 12.212556 0.002291 1.000000 0.000237 0.269953 51
    221.462897 369.751973 0.924880 0.195529 0.039012 0.046470 44.428978 42.977845 0.001852 0.003875
    0.018438 0.031479 0.010773 0.026613 11 20
i 91 0.530658 1.250157 1.001781 12.235451 5.806192 0.001111 1.000000 0.000024 0.459789 51 502.988878
    361.451376 0.593942 0.766003 0.026132 0.596502 42.262197 21.790696 0.002325 0.002672 0.020442
    0.010953 0.007605 0.005624 12 20
i 91 10.533517 1.003668 1.000298 21.235664 28.765108 0.004258 1.000000 0.000002 0.434040 51
    246.095740 349.851700 0.631601 0.026734 0.058017 0.028467 45.480324 10.843876 0.002588 0.001174
    0.028075 0.049208 0.018565 0.032892 11 20
i 91 42.972070 1.111392 1.008250 23.912337 33.183177 0.001552 1.000000 0.000264 0.263528 51
    349.070911 81.259541 0.637278 0.665324 0.011256 0.021519 31.693800 37.934739 0.003614 0.001013
    0.032746 0.020204 0.028015 0.017660 11 20
i 91 27.388519 1.200477 1.014164 25.806312 9.538925 0.004411 1.000000 0.000092 0.380792 51
    382.942306 240.768482 0.205539 0.547890 0.016066 0.000788 38.001879 29.334756 0.003752 0.000965
    0.032250 0.045301 0.025941 0.035237 12 20
i 91 3.147027 2.328379 1.050209 11.557615 6.747533 0.004767 1.000000 0.000111 0.447779 51 417.949135
    199.894772 0.090578 0.600992 0.020910 0.010494 43.925430 29.752853 0.002104 0.003667 0.024535
    0.046962 0.004203 0.030347 11 20
i 91 3.161525 2.509141 1.028763 11.210563 29.819757 0.003492 1.000000 0.000112 0.397133 51
    382.983219 294.322172 0.974044 0.882551 0.057966 0.125899 1.702197 30.215201 0.004545 0.004454
    0.030608 0.015039 0.025649 0.007095 12 20
i 91 4.291699 1.005965 1.011751 2.762556 13.482892 0.002567 1.000000 0.000004 0.301567 51 296.799137
    354.451145 0.317113 0.454566 0.002230 0.058115 10.425779 36.181478 0.001092 0.000866 0.025893
    0.018302 0.020209 0.004356 11 20
i 91 42.344021 1.034097 1.010903 29.748766 11.850923 0.001012 1.000000 0.000201 0.420530 51
    496.665051 277.845165 0.426429 0.820081 0.195711 0.000179 31.249763 10.102287 0.004463 0.004721
    0.023667 0.037704 0.003329 0.024100 12 20
i 91 4.972599 1.015221 1.006219 20.597267 26.831744 0.005881 1.000000 0.000151 0.347199 51 81.603286
    97.333739 0.542855 0.921523 0.008330 0.186362 21.566389 2.016533 0.003684 0.004706 0.047529
    0.034261 0.038505 0.007104 11 20
i 91 55.266693 2.127246 2.444987 17.406510 13.909124 0.005987 1.000000 0.000002 0.533380 51
    444.133367 388.704035 0.161166 0.149752 0.184782 0.028347 19.193611 49.575845 0.003837 0.001327
    0.030500 0.044314 0.010063 0.027128 11 20
i 91 44.419223 2.060408 4.396003 19.235041 14.726844 0.001359 1.000000 0.000045 0.598069 51
    331.313751 375.885142 0.832471 0.945357 0.000473 0.001410 34.617428 12.673432 0.004940 0.004401
    0.048228 0.022840 0.027322 0.013676 11 20
i 91 52.207487 1.123216 3.988786 13.268198 7.015059 0.001005 1.000000 0.000005 0.302357 51
    401.788345 210.207239 0.760479 0.271427 0.187022 0.000539 2.590272 16.295923 0.004802 0.002324
    0.029123 0.033023 0.011319 0.011954 11 20
i 91 34.897467 1.438284 2.557020 3.826960 9.992743 0.001862 1.000000 0.000183 0.115846 51 502.493396
    365.882727 0.886824 0.646097 0.056773 0.365540 19.480481 19.292795 0.003018 0.004688 0.019578
    0.033670 0.016146 0.017682 12 20
i 91 52.202535 1.388993 1.709706 20.421804 6.279188 0.001810 1.000000 0.000239 0.365371 51
    316.574511 146.784494 0.542519 0.373754 0.011330 0.009799 19.196663 31.242133 0.001133 0.005155
    0.014992 0.021268 0.005376 0.012509 12 20
i 91 34.356318 1.414490 2.964840 11.281729 14.417507 0.002101 1.000000 0.000062 0.562568 51
    364.665656 234.811440 0.254978 0.006867 0.051352 0.000448 8.324612 16.512601 0.003065 0.001889
    0.031015 0.045147 0.022130 0.036235 12 20

; P1 p2   p3     p4      p5    p6    p7    p8      p9      p10    p11    p12     p13
;                kamp    ifrq1 ifrq2 ta    aa      as      tr     ifn    zch     (kmfr)

i 92 55.671469 2.145553 0.501468 1478.583891 1478.822762 0.007709 0.562916 0.033690 0.310922 4 4
    18.202745
i 92 53.663110 1.089162 0.200738 1259.465423 1255.179522 0.004401 0.810194 0.011904 0.158360 1 4
    28.402758
i 92 53.609770 1.075796 0.268536 1180.354730 1182.571965 0.006115 0.221620 0.148848 0.022320 1 4
    9.520546
i 92 53.405279 2.730986 0.209857 894.494861  897.815974  0.012177 0.855019 0.000337 0.189176 2 4
    41.278014
i 92 54.622894 1.103151 0.595130 1091.535059 1090.580475 0.047042 0.795527 0.152296 0.009592 4 4
    34.176436
i 92 57.313850 5.681797 0.369274 1354.027585 1357.898878 0.017413 0.133454 0.041809 0.105345 4 4
    45.611636
i 92 53.589450 1.129314 0.210868 947.969358  950.850862  0.002310 0.403117 0.044193 0.008239 3 4
    21.224916
i 92 53.615226 1.726270 0.299757 1231.560719 1234.728883 0.102707 0.944175 0.092485 0.440216 2 4
    8.689112
i 92 53.724237 1.886125 0.296738 971.874684  970.571695  0.004544 0.191215 0.086033 0.037271 1 4
    14.365589
i 92 53.926483 4.084532 0.276028 930.954321  929.660974  0.002246 0.470080 0.043115 0.021712 4 4
    49.160182
i 92 54.217076 1.155251 0.287140 1227.583103 1230.303025 0.008694 0.590410 0.010118 0.083532 3 4
    5.989944
i 92 54.277333 1.870667 0.332906 1040.821455 1037.727723 0.057504 0.707773 0.006146 0.614280 2 4
    10.290668
i 92 53.962251 1.491441 0.442294 1120.645983 1116.778613 0.013647 0.565086 0.128945 0.007244 1 4
    27.900309
i 92 54.300857 1.959881 0.240652 1001.494536 1000.962028 0.004349 0.296713 0.039726 0.326000 2 4
    50.884360
i 92 53.921746 1.082569 0.592619 918.595402  915.134228  0.026942 0.812364 0.422261 0.036141 2 4
    46.624011
i 92 56.244294 1.258182 0.200112 1055.557348 1059.065469 0.002742 0.367604 0.011408 0.173968 3 4
    53.049676
i 92 55.342032 3.478557 0.244689 1433.374138 1434.008878 0.007251 0.229119 0.006401 0.596363 2 4
    22.159530
i 92 54.837343 2.705236 0.481093 990.120072  993.542660  0.045423 0.836370 0.140437 0.091530 4 4
    28.570241
i 92 53.540883 1.042408 0.382726 887.049619  890.022974  0.001822 0.224971 0.192350 0.038609 2 4
    49.999093
i 92 54.238442 1.117574 0.435288 876.432414  878.256169  0.006935 0.620018 0.029423 0.153752 3 4
    26.858027
i 92 54.153795 2.484058 0.460186 928.864032  928.552036  0.028663 0.451705 0.111280 0.159486 2 4
    51.183437
i 92 53.722315 1.141581 0.219486 864.110499  866.349008  0.016142 0.704614 0.249115 0.068777 4 4
    33.635107
i 92 47.240992 1.568434 0.400000 228.447022  229.232826  0.004948 0.347910 0.052905 0.176015 4 10
    13.200503
i 92 46.970253 1.192713 0.400000 235.781586  235.719578  0.033636 0.168336 0.001402 0.101609 3 10
    12.070267
i 92 49.002371 1.322404 0.400000 222.675895  222.865917  0.003317 0.994108 0.122943 0.267545 3 10
    44.349960
i 92 47.438073 1.069707 0.400000 218.579990  217.725165  0.002371 0.465795 0.035758 0.097673 3 10
    51.050348
i 92 48.052014 4.599283 0.400000 257.376677  257.924636  0.048042 0.103626 0.008806 0.556859 1 10
    38.075299
i 92 46.825162 1.002845 0.400000 220.175983  221.180944  0.001220 0.213271 0.194303 0.084385 1 10
    20.494161
; (rand)
i 93 1 120 80  17000 70    12 0.01 1.0 55 1 2  950
i 93 1 120 400 200   16000 23 0.1  1.0 44 2 5  250000
i 93 1 120 200 13000 50    34 0.2  1.0 33 3 8  350000
i 93 1 120 100 400   14000 45 1.0  0.3 22 4 11 450000

i 93 7.235797  0.544023 0.205528  88.869943  198.762770  0.115697 0.698433 0.319202 0.163433 2 2
    8.061952
i 93 8.235222  0.515974 1.522601  80.175969  141.535354  0.107502 0.015512 0.984521 0.101038 2 2
    50.993873
i 93 9.597752  0.580054 3.244700  80.749916  673.462475  0.163480 0.971235 0.038841 0.152161 4 2
    3.490802
i 93 9.858042  0.531460 4.638436  963.112492 1049.777745 0.106665 0.013195 0.988106 0.114926 1 2
    6.550632
i 93 11.326693 0.503908 0.225171  114.845220 351.026361  0.104557 0.741908 0.302159 0.125112 4 2
    260.935025
i 93 12.256514 1.638440 22.957303 255.527137 815.219720  0.319710 0.945595 0.056463 0.130024 2 2
    1.431325
i 93 13.608328 0.576496 0.348988  81.387703  80.044119   0.172130 0.062097 0.944450 0.110086 3 2
    104.697289
i 93 14.259076 2.323764 5.124031  96.922331  351.392720  0.107755 0.297034 0.730003 0.402451 1 2
    39.646303
i 93 15.304888 2.223799 0.493298  80.044989  737.533358  0.121705 0.840169 0.235041 0.113308 3 2
    34.854004
i 93 17.751985 1.100938 0.459688  86.421095  142.030050  0.147551 0.489319 0.576082 0.144496 1 2
    90.964443
i 93 18.736371 1.274778 0.457039  222.830372 220.760438  0.231301 0.825047 0.202729 0.215799 1 2
    20.096815

;          p4    p5      p6      p7      p8      p9    p10     p11  p12   p13  p14    p15  p16   p17  p18   p19  p20   p21     p22
;          kamp  zin     zout    ta      aa      as    tr      f1s  f1e   f2s  f2e    f3s  f3e   f4s  f4e   f5s  f5e   fbk     (loc)
i 95 0 120 9.0  51 52 2.0  1.0 0.5 60.0 8000 8010 7000 6990 6000 6010 5000 4990 2000 2010 .9999 .8
i 95 0 120 10.0 52 53 5.0  1.0 0.7 50.0 1000 990  990  1000 980  970  950  960  930  920  .9998 .6
i 95 0 120 11.0 53 54 10.0 1.0 0.9 40.0 900  910  880  870  860  870  840  830  820  830  .9997 .4
i 95 0 120 12.0 54 55 15.0 0.8 1.0 30.0 800  790  770  780  750  740  730  740  710  700  .9996 .5
i 95 0 120 13.0 55 1  20.0 0.6 1.0 20.0 700  710  600  590  500  510  400  390  300  310  .9995 .2

;          p4    p5      p6      p7       p8       p9   p10     p11  p12   p13    p14     p15    p16    p17 p18  p19  p20   p21  p22  p23   p24    p25
;          zsig  freson1 freson2 fhi1     fhi2     flo1 flo2    bwc1 bwc2  id     ie1     fb1    fb2    o1  o2   o1v  o2v   o1o  o2o  i1    im     oloc
i 97 0 120 1  6943.93 3561.60 10365.28 10365.28 8000 7000 0.8  0.6  1.03   .9990 .06  .07  0   0.5
    .01 .9  .001 .5   .0007 2.9011 .9
i 97 0 120 4  1826.78 3561.60 6075.94  6075.94  2000 5000 0.02 0.1  1.0012 .9992 .02  .009 1.0 0   .2
    .8  .2   .04  .008  12.19  .7
i 97 0 120 7  126.43  126.43  4651.89  144.49   900  130  0.2  0.04 1.0014 .9994 .035 .023 0   3.3 .7
    .07 .4   .3   .012  9.2    .3
i 97 0 120 10 22.28   1223.80 1598.84  1598.84  85   1300 0.08 0.3  1.0008 .9993 .015 .025 2.1 0
    .05 .6  .8   .002 .009  5.21   .1

e
</CsScore>
</CsoundSynthesizer>
