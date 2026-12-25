<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-fm-three-carriers.csd: Virtual Sound: One Modulator, Three Carriers
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; fm1.orc
          instr     1
icamp     =         p4                        ; 1st carrier amp
icfrq     =         p5                        ; 1st carrier freq
imfrq     =         p6                        ; modulator freq
indx      =         p7                        ; max index value
icamp2    =         p8                        ; 2nd carrier amp
icfrq2    =         p9                        ; 2nd carrier freq
icamp3    =         p10                       ; 3rd carrier amp
icfrq3    =         p11                       ; 3rd carrier freq

kenvcar   linseg    0, p3/2, icamp, p3/2, 0   ; 1st indx envelope
kenvcar2  linseg    0, p3/2, icamp2, p3/2, 0  ; 2nd indx envelope
kenvcar3  linseg    0, p3/2, icamp3, p3/2, 0  ; 3rd indx evnelope
kenvindx  linseg    0, p3/4, indx, p3/4, 0, p3/4, indx, p3/4, 0

acar1     foscili   kenvcar, 1, icfrq, imfrq, kenvindx, 1
acar2     foscili   kenvcar2, 1, icfrq2, imfrq, kenvindx, 1
acar3     foscili   kenvcar3, 1, icfrq3, imfrq, kenvindx, 1

          outall    acar1+acar2+acar3

          endin
</CsInstruments>
<CsScore>
; fm1.sco
f 1 0 4096 10 1
;      icamp icfrq imfrq indx icamp2   icfrq2  icamp3  icfrq3
i 1 0  6 .322 100 100 5 .322 200 .215 300
i 1 7  6 .322 100 113 5 .322 258 .215 356
i 1 14 6 .322 100 107 5 .322 111 .215 117
</CsScore>
</CsoundSynthesizer>
