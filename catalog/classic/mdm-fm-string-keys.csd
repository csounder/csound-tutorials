<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-fm-string-keys.csd: FM String on the Keys
; Bill Schottstaedt. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; SCHOTTSTAEDT FM STRING INSTRUMENT FROM DODGE
; p4 = amp p5 = pch p6 = rise p7 = dec p8 = vibdel p9 = vibwth p10 = vibrte

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .2, .01

; iamp          =         p4
iamp      =         15000
; ifc           =         cpspch(p5)                    ;S = fc +- ifm1 +- kfm2 +- lfm3
ifc       =         cpspch(5.00)
ifm1      =         ifc
ifm2      =         ifc*3
ifm3      =         ifc*4
indx1     =         7.5/log(ifc)    ; RANGE FROM CA 2 TO 1
indx2     =         15/sqrt(ifc)    ; RANGE FROM CA 2.6 TO .5
indx3     =         1.25/sqrt(ifc)  ; RANGE FROM CA .2 TO .038
kvib      init      0

; timout   0,p8,transient                ;DELAYS VIBRATO FOR P8 SECONDS
          timout    0, .75, transient
; kvbctl        linen     1,.5,p3-p8,.1                 ;VIBRATO CONTROL ENVELOPE
kvbctl    linen     1, .5, 2-.75, .1
krnd      randi     .0075, 15       ; RANDOM DEVIATION IN VIB WIDTH
; kvib          oscili    kvbctl*p9+krnd,p10*kvbctl,1   ;VIBRATO GENERATOR
kvib      oscili    kvbctl*.03+krnd, 5.5*kvbctl, 1

transient:
; timout   .2,p3,resume                ;EXECUTE FOR .2 SECS ONLY
          timout    .2, 2, resume

ktrans    linseg    1, .2, 0, 1, 0  ; TRANSIENT ENVELOPE
anoise    randi     ktrans, .2*ifc  ; NOISE...
; attack        oscil     anoise,2000,1                 ;...CENTERED AROUND 2KHZ
attack    oscil     anoise, knote, 1

resume:
; amod1         oscili    ifm1*(indx1+ktrans),ifm1,1
amod1     oscili    ifm1*(indx1+ktrans), knote, 1
; amod2         oscili    ifm2*(indx2+ktrans),ifm2,1
amod2     oscili    ifm2*(indx2+ktrans), knote*3, 1
; amod3         oscili    ifm3*(indx3+ktrans),ifm3,1
amod3     oscili    ifm3*(indx3+ktrans), knote*4, 1
; asig          oscili    iamp,(ifc+amod1+amod2+amod3)*(1+kvib),1
asig      oscili    iamp, (amod1+amod2+amod3)*(1+kvib), 1
; asig          linen     asig+attack,p6,p3,p7
asig      linen     asig+attack, .2, 2, .2

; out      asig
          outs      (asig*kgate)/218453, (asig*kgate)/218453

          endin
</CsInstruments>
<CsScore>
; TEST SCORE FOR SCHOTTSTAEDT STRING
f 1 0 512 10 1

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
</CsScore>
</CsoundSynthesizer>
