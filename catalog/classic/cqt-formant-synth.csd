<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cqt-formant-synth.csd: Formant Synth with Glottal Parameters
; Andreas Bergsland. From The Csound Catalog: CsoundQt Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FORMANT SYNTHESIZER WITH GLOTTAL PARAMETERS
; Andreas Bergsland, 2009

giSine    ftgen     0, 0, 1024, 10, 1

; TRIGGER INSTRUMENT
          instr     1999      ; the end
          event_i   "e", 0, 30
          endin

          instr     1
; Get value for global source
kOpenQ    init      0.835     ; Open quotient, 0.01 to 0.99
kSpeedQ   init      2.933     ; Speed quotient, 0.8 to 4
; On value
kon       init      0         ; On
; Trigger play instrument
konchanged changed   kon
ktrig     =         kon * konchanged ; only turn on when it's 1 and its just changed to 1
          schedkwhen ktrig, 0, 2, 10, 0, 100, kOpenQ, kSpeedQ

          if (konchanged == 1 && kon == 0) then
          turnoff2  10, 2, 0
          endif

; Turn off MIDI triggered note
kstatus, kchan, kdata1, kdata2 midiin
          if (kstatus == 128) then
          turnoff2  10, 2, 0
          endif

kspectrum init      0         ; Spectrum, 0 to 1
kchanged  changed   kspectrum
          if (kchanged == 1 || (konchanged == 1 && kon == 0) || kstatus == 144) then
          if (kspectrum == 1) then

          else

          endif
          endif
          endin

          instr     2         ; MIDI trigger
; turn off sound from button

          turnoff2  10, 1, 0

icps      =         cpsmidinn(p4)

kOpenQ    init      0.835     ; Open quotient, 0.01 to 0.99
kSpeedQ   init      2.933     ; Speed quotient, 0.8 to 4
          schedkwhen 1, 0, 2, 10, 0, 100, kOpenQ, kSpeedQ
          turnoff
          endin

; FORMANT SYNTHESIZER INSTRUMENT
          instr     10

; Get formant parameters
kcutoff1  =         1143      ; Formant 1: Frequency, 250 to 1200
kreson1   init      20.855    ; Formant 1: Resonance, 0.5 to 30
kcutoff2  =         2816      ; Formant 2: Frequency, 800 to 3200
kreson2   init      30        ; Formant 2: Resonance, 0.5 to 30
kcutoff3  =         3500      ; Formant 3: Frequency, 2400 to 3500
kreson3   init      30        ; Formant 3: Resonance, 0.5 to 30
kcutoff4  =         4955      ; Formant 4: Frequency, 3500 to 5000
kreson4   init      50        ; Formant 4: Resonance, 0.5 to 50

iflen     =         4096

; Get glottal parameters
iOpenQ    =         p4
iSQ       =         p5 * 12/14 ; Speed quotient - compensate for the number of open vs closed segments in the ftable linseg

iOpen     =         iOpenQ * iflen
iClose    =         iflen - iOpen
ip        =         iOpen/26  ; Calculate duration for segments in the open phase
iO        =         ip * iSQ  ; Apply speed quotient for opening
iC        =         ip / iSQ  ; and closing phase

iOp       =         14*iO     ; Scale so that values fits the open phase
iCl       =         12*iC
iT        =         (iOp + iCl)/iOpen

iO        =         iO / iT   ; Calulate open
iC        =         iC / iT   ; and closed segments

; Values for a glottal waveform taken from Inger Karlsson (1988), "Glottal waveform parameters for different speaker types" (Could be mapped more accurately)
i0        =         0         ; t1
i1        =         .02
i2        =         .05
i3        =         .1
i4        =         .15
i5        =         .24
i6        =         .33
i7        =         .45
i8        =         .575
i9        =         .645
i10       =         .775
i11       =         .845
i12       =         .945
i13       =         .985
i14       =         .99       ; ca.t2
i15       =         .95
i16       =         .8
i17       =         .57
i18       =         .3        ; ca.t3
i19       =         .11
i20       =         .06
i21       =         .04
i22       =         .02
i23       =         .01
i24       =         .002
i25       =         .001
i26       =         0         ; t4

; Make ftable for glottal waveform
isource   ftgen     102, 0, iflen, 7, i0, iO, i1, iO, i2, iO, i3, iO, i4, iO, i5, iO, i6, iO, i7, iO, i8, iO, i9, iO, \
                      i10, iO, i11, iO, i12, iO, i13, iO, i14, iC, i15, iC, i16, iC, i17, iC, i18, iC, i19, iC, i20, \
                      iC, i21, iC, i22, iC, i23, iC, i24, iC, i25, iC, i26, iClose, 0

kf0       init      220       ; Pitch in Hz, 90 to 800
kamp      linen     .598, .2, p3, .35

; JITTER, three different opcodes
kcpsMin   =         8
kcpsMax   =         20
kjitamp   =         .025
kjit1     jspline   kjitamp, kcpsMin, kcpsMax

kjitamp   =         .027
kcpsMin   =         2
kcpsMax   =         20
kjit2     jitter    2.7, 2, 20

ktotamp   =         .027
kamp1     =         .2
kcps1     =         1.5
kamp2     =         .25
kcps2     =         4.5
kamp3     =         .3
kcps3     =         15.5
kjit3     jitter2   ktotamp, kamp1, kcps1, kamp2, kcps2, kamp3, kcps3

kjitOn    init      0         ; Jit on, 0 to 1
kjit      =         kjit3 * kjitOn

; VIBRATO

kvibamp   expseg    0.001, p3*.3, 1.5, p3*.7, 2.5
ivibfrek  =         5.6
kvibrand  randh     .1, ivibfrek
kvibfrek  =         ivibfrek + kvibrand

kvibOn    init      1         ; Vibrato, 0 to 1
kvib      oscil     kvibamp * kvibOn, kvibfrek, giSine

; SHIMMER

kShimOn   init      0         ; Shimmer on, 0 to 1
iavgshim  =         (ampdb(0.39)/ampdb(0))-1

kshimamp  =         kamp * iavgshim * kShimOn
kcpsMin   =         8
kcpsMAx   =         20
kshim     jspline   kshimamp, kcpsMin, kcpsMax

; Overshoot

kOShoot   init      0         ; O shoot, 0 to 1
if0       =         i(kf0)
iOShoot   =         i(kOShoot)
iamount   =         .08 * if0 * iOShoot

kOShoot   linseg    iamount, .06, 0, p3-.05, 0

; MAKE SOURCE SOUND

; Noise
kNoise    init      0.108     ; Noise, 0 to 0.2
anoise    rand      kamp * kNoise
anoise    butbp     anoise, 4500, 4000

; Glottal pulses
avoiced   oscili    kamp + kshim, kf0 + (kjit*kf0) + kvib + kOShoot, isource

alyd      =         avoiced  + anoise
; FORMANT FILTERS - reson with double filtering

aform1    reson     alyd, kcutoff1, kreson1 * kcutoff1 / 100
aform1    reson     aform1, kcutoff1, kreson1 * kcutoff1 / 100
aform2    reson     alyd, kcutoff2, kreson2 * kcutoff2 / 100
aform2    reson     aform2, kcutoff2, kreson2 * kcutoff2 / 100
aform3    reson     alyd, kcutoff3, kreson3 * kcutoff3 / 100
aform3    reson     aform3, kcutoff3, kreson3 * kcutoff3 / 100
aform4    reson     alyd, kcutoff4, kreson4 * kcutoff4 / 100
aform4    reson     aform4, kcutoff4, kreson4 * kcutoff4 / 100

; add formant jitter (experimental)
kcutoff1  =         kcutoff1 + kcutoff1*kjit3*.3
kcutoff2  =         kcutoff2 + kcutoff2*kjit3*.3
kcutoff3  =         kcutoff3 + kcutoff3*kjit3*.3
kcutoff4  =         kcutoff4 + kcutoff4*kjit3*.3

; aform4 reson   alyd,   kcutoff4, kreson4 * kcutoff4 / 100
; aform3 reson   aform4, kcutoff3, kreson3 * kcutoff3 / 100
; aform2 reson   aform3, kcutoff2, kreson2 * kcutoff2 / 100
; aform1 reson   aform2, kcutoff1, kreson1 * kcutoff1 / 100

; balance
abal1     balance   aform1, alyd
abal2     balance   aform2, alyd
abal3     balance   aform3, alyd
abal4     balance   aform4, alyd

; get formant amps
kFamp1    init      0.68      ; Formant 1: Level, 0 to 1
kFamp2    init      0.1       ; Formant 2: Level, 0 to 1
kFamp3    init      0.04      ; Formant 3: Level, 0 to 1
kFamp4    init      0.02      ; Formant 4: Level, 0 to 1

; Mix
afilt     =         abal1 * kFamp1 +abal2 * kFamp2 +abal3 * kFamp3 + abal4*kFamp4

; Master Volume
kMasterVol init      0.505051 ; Volume, 0 to 1
aout      =         afilt * kMasterVol

; View spectrum

          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1    0 14
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
