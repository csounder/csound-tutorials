<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-ats-noise.csd: ATS: the Noise Bands
; Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
itabc     =         p7                      ; table with the 25 critical band frequency edges
iscal     =         1                       ; reson filter scaling factor
iamp      =         p4                      ; amplitude scaler
iband     =         p5                      ; energy band required
if1       table     iband-1, itabc          ; lower edge
if2       table     iband, itabc            ; upper edge
idif      =         if2-if1
icf       =         if1 + idif*.5           ; center frequency value
ibw       =         icf*p6                  ; bandwidth
iatsfile  =         p8                      ; ats file name

idur      ATSinfo   iatsfile, 7             ; get duration

ktime     line      0, p3, idur             ; time pointer

ken       ATSreadnz ktime, iatsfile, iband  ; get frequency and amplitude values
anoise    gauss     1
aout      reson     anoise*sqrt(ken), icf, ibw, iscal ; synthesize with scaling

          outall    aout*iamp
          endin
</CsInstruments>
<CsScore>
; sine wave table
f 1 0 16384 10 1
; the 25 critical bands edge's frequencies
f 2 0 32 -2 0 100 200 300 400 510 630 770 920 1080 1270 1480 1720 2000 2320 2700 3150 3700 4400 5300
    6400 7700 9500 12000 15500 20000

; an ats file name

; a macro that synthesize the noise data along all the 25 critical bands

; ditto...original sound duration is 3.633 secs.
; stretched 300%
i 1 0 10.899 1 1  .05 2 "female-speech.ats"
i 1 . .      . 2  .   . "female-speech.ats"
i 1 . .      . 3  .   . .
i 1 . .      . 4  .   . .
i 1 . .      . 5  .   . .
i 1 . .      . 6  .   . .
i 1 . .      . 7  .   . .
i 1 . .      . 8  .   . .
i 1 . .      . 9  .   . .
i 1 . .      . 10 .   . .
i 1 . .      . 11 .   . .
i 1 . .      . 12 .   . .
i 1 . .      . 13 .   . .
i 1 . .      . 14 .   . .
i 1 . .      . 15 .   . .
i 1 . .      . 16 .   . .
i 1 . .      . 17 .   . .
i 1 . .      . 18 .   . .
i 1 . .      . 19 .   . .
i 1 . .      . 20 .   . .
i 1 . .      . 21 .   . .
i 1 . .      . 22 .   . .
i 1 . .      . 23 .   . .
i 1 . .      . 24 .   . .
i 1 . .      . 25 .   . .

e
</CsScore>
</CsoundSynthesizer>
