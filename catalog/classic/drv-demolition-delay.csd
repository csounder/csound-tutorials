<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-demolition-delay.csd: Demolition Delay
; Igor Vogels. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

          instr     1

; aIn, aIn      =         inch:a(1)
aIn, aIn2 diskin2   "808loop.wav", 1, 0, 1  ; the live input
aIn       =         aIn

kTime     =         0.2                     ; Delay: Time, 0.1 to 2
kPortTime linseg    0, 0.01, 0.1
kTime     portk     kTime, kPortTime
kFB       init      0.8                     ; Delay: Feedback, 0 to 1
iMaxTime  =         4

kpre      init      4                       ; Drive: Pre-gain, 0.1 to 100
kpost     init      1                       ; Drive: Post-gain, 0.1 to 1
kshap1    init      .3
kshap2    init      .3
aDis      distort1  aIn, kpre, kpost, kshap1, kshap2, 1

aDisB     balance   aDis, aIn

aInDel    vdelay    aDisB, a(kTime)*1000, iMaxTime*1000

aBufL     delayr    iMaxTime
aTapL     deltapi   a(kTime) * 2            ; n.b. delay time doubled
          delayw    aDisB + (aTapL * kFB)

aBufR     delayr    iMaxTime
aTapR     deltapi   a(kTime) * 2
          delayw    aInDel + (aTapR * kFB)

kFXLevel  init      1                       ; Delay: Fx level, 0 to 1

          outs      (aDisB + (aTapL * kFXLevel))*.21, (aDisB + (((aTapR * ceil(kFB)) + aInDel) * kFXLevel))*.21

k1        rms       aDisB + (aTapL * kFXLevel), 20
k2        rms       aDisB + (((aTapR * ceil(kFB)) + aInDel) * kFXLevel), 20

          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
