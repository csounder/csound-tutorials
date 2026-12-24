<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-ats-cross.csd: ATS: One Sound Gives Its Levels to Another
; Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ATS files

          instr     1
iamp      =         p4         ; general amplitude scaler

ilev1     =         p5         ; level of iats1 partials
ifd1      =         2^(p6/12)  ; frequency deviation for iats1 partials

ilev2     =         p7         ; level of ats2 partials
ifd2      =         2^(p8/12)  ; frequency deviation for iats2 partials

itau      =         p9         ; audio table

inp1      ATSinfo   "flute-A5.ats", 3
inp2      ATSinfo   "oboe-A5.ats", 3
idur1     ATSinfo   "flute-A5.ats", 7
idur2     ATSinfo   "oboe-A5.ats", 7

ktime     line      0, p3, idur1
ktime2    line      0, p3, idur2

          ATSbufread ktime, ifd1, "flute-A5.ats", inp1
aout      ATScross  ktime2, ifd2, "oboe-A5.ats", itau, ilev2, ilev1, inp2

          outall    (aout*iamp)*.89

          endin
</CsInstruments>
<CsScore>
; sine wave for the audio table
f 1 0 16384 10 1

;   start dur amp lev1 f1 lev2 f2 table
i 1 0     2.3 .75 0    0  1    0  1  ; original oboe
i 1 +     .   .   0.25 .  .75  .  .  ; oboe 75%, flute 25%
i 1 +     .   .   0.5  .  0.5  .  .  ; oboe 50%, flute 50%
i 1 +     .   .   .75  .  .25  .  .  ; oboe 25%, flute 75%
i 1 +     .   .   1    .  0    .  .  ; oboe partials with flute's amplitudes

e
</CsScore>
</CsoundSynthesizer>
