<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-echo-four.csd: Echoes in Four Dimensions
; Jens Groh, after Wolfgang Foag. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; global constants

; sampling rate related constants:
gisr2     =         sr * 0.5
giisr     =         1.0 / sr
giikr     =         1.0 / kr
giiks     =         1.0 / ksmps
giisr2    =         2.0 / sr
gisr4     =         sr * 0.25
giisr4    =         4.0 / sr

; other useful constants:
gipi      =         3.1415926536
gieps     =         0.0000000001

; midi channels

gkc01     init      .9   ; Angle 1, -3.14 to 3.14
gkc02     init      .5   ; Angle 2, -3.14 to 3.14
gkc03     init      -.7  ; Angle 3, -3.14 to 3.14
gkc04     init      .4   ; Time 1, -1 to 1
gkc05     init      1.2  ; Angle 4, -3.14 to 3.14
gkc06     init      .3   ; Angle 5, -3.14 to 3.14
gkc07     init      -.4  ; Angle 6, -3.14 to 3.14
gkc08     init      .15  ; Time 2, -1 to 1
gkc09     init      0
gkc10     init      0
gkc11     init      0
gkc12     init      -.2  ; Time 3, -1 to 1
gkc13     init      .6   ; Damping, 0 to .95
gkc14     init      .8   ; Feedback, 0 to .95
gkc15     init      .6   ; Size, -1 to 1
gkc16     init      -.5  ; Time 4, -1 to 1

; global instruments

; Mischer initialisieren / initialize mixer:
gabus1    init      0.0
gabus2    init      0.0

gigabfunc ftgen     11, 0, 1024, 10, 1, 1, 1, 1, 1

; Effektinstrument starten / start effect instrument:
          turnon    98   ; Luxusversion / luxury version
; turnon     99        ; Sparversion / "light" version
          instr     1999 ; the end
          event_i   "e", 0, 16
          endin

          instr     1    ; --------- signal source (MIDI) --------------------------------------------;

iampl     =         .412*p5/127
ifreq     =         cpsmidinn(p4)

; Eingangssignal / input signal:
; (eigenen Dateinamen einsetzen) / (insert own file name)
; ainl,ainr  diskin     "guitar.wav", 1.0
ainl      oscili    iampl, ifreq, 11
ainr      oscili    iampl, ifreq*1.5, 11
; Klickunterdrueckung / click suppression:
          xtratim   giikr
krls      release
arlsenv   interp    1.0 - krls

; Ausgang zum Mischer / output to mixer:
gabus1    =         gabus1 + ainl * arlsenv
gabus2    =         gabus2 + ainr * arlsenv

          endin

          instr     98   ; -------- 4-D echo --------------------------------------------------------;

; Raumgroesse grob / room size coarse:
inomdly   =         0.03
imaxdly   =         inomdly * 40.0
ksize     =         (10.0 ^ gkc15) * inomdly

; Verzoegerungszeiten fein / delay times fine:
atdly1    interp    (4.0 ^ gkc04) * ksize - giikr
atdly2    interp    (4.0 ^ gkc08) * ksize - giikr
atdly3    interp    (4.0 ^ gkc12) * ksize - giikr
atdly4    interp    (4.0 ^ gkc16) * ksize - giikr

; Verzoegerungen / delays:
asig1     init      0.0
adummy    delayr    imaxdly - giikr
adsig1    deltap3   atdly1
          delayw    asig1
asig2     init      0.0
adummy    delayr    imaxdly - giikr
adsig2    deltap3   atdly2
          delayw    asig2
asig3     init      0.0
adummy    delayr    imaxdly - giikr
adsig3    deltap3   atdly3
          delayw    asig3
asig4     init      0.0
adummy    delayr    imaxdly - giikr
adsig4    deltap3   atdly4
          delayw    asig4

; Drehmatrix / rotation matrix:
kccd      =         cos(gkc01)
kcad      =         cos(gkc02)
kcac      =         cos(gkc03)
kcbd      =         cos(gkc05)
kcbc      =         cos(gkc06)
kcab      =         cos(gkc07)
kscd      =         sin(gkc01)
ksad      =         sin(gkc02)
ksac      =         sin(gkc03)
ksbd      =         sin(gkc05)
ksbc      =         sin(gkc06)
ksab      =         sin(gkc07)
aa11      interp    kcab * kcbc * kcbd + ksab * ksad * ksbd
aa12      interp    - ksab * kcad * kcac - kcab * ksbc * ksac
aa13      interp    ksab * kcad * ksac - kcab * ksbc * kcac
aa14      interp    - kcab * kcbc * ksbd + ksab * ksad * kcbd
aa21      interp    ksab * kcbc * kcbd - kcab * ksad * ksbd
aa22      interp    kcab * kcad * kcac - ksab * ksbc * ksac
aa23      interp    - kcab * kcad * ksac - ksab * ksbc * kcac
aa24      interp    - ksab * kcbc * ksbd - kcab * ksad * kcbd
aa31      interp    kccd * ksbc * kcbd - kscd * kcad * ksbd
aa32      interp    - kscd * ksad * kcac + kccd * kcbc * ksac
aa33      interp    kscd * ksad * ksac + kccd * kcbc * kcac
aa34      interp    - kccd * ksbc * ksbd - kscd * kcad * kcbd
aa41      interp    kscd * ksbc * kcbd + kccd * kcad * ksbd
aa42      interp    kccd * ksad * kcac + kscd * kcbc * ksac
aa43      interp    - kccd * ksad * ksac + kscd * kcbc * kcac
aa44      interp    - kscd * ksbc * ksbd + kccd * kcad * kcbd

; Rueckkopplungsmatrix / feedback matrix:
afdbk     interp    gkc14
asig1     =         afdbk * (aa11 * adsig1 + aa12 * adsig2 + aa13 * adsig3 + aa14 * adsig4)
asig2     =         afdbk * (aa21 * adsig1 + aa22 * adsig2 + aa23 * adsig3 + aa24 * adsig4)
asig3     =         afdbk * (aa31 * adsig1 + aa32 * adsig2 + aa33 * adsig3 + aa34 * adsig4)
asig4     =         afdbk * (aa41 * adsig1 + aa42 * adsig2 + aa43 * adsig3 + aa44 * adsig4)

; Hoehendaempfung / treble damping:
kdamp     =         (1.0 - gkc13) * gisr2
asig1     tone      asig1, kdamp
asig2     tone      asig2, kdamp
asig3     tone      asig3, kdamp
asig4     tone      asig4, kdamp

; Addiere Eingang / add input:
adry      interp    1.0 - gkc14 * gkc14
asig1     =         asig1 + adry * gabus1
asig2     =         asig2 + adry * gabus2

; Ausgangssignal mit Pegelausgleich / output signal with level compensation:
again     interp    1.0 + gkc14 * gkc14
          outs      asig1 * again, asig2 * again

; Mischer initialisieren / initialize mixer:
gabus1    =         0.0
gabus2    =         0.0

          endin
</CsInstruments>
<CsScore>
i 1999 0 16  ; stops after 16 seconds
; allow midi realtime playing for 24 hours:
; f 0 86400

; stop after 30 seconds when writing file:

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
</CsScore>
</CsoundSynthesizer>
