<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-ats-one-partial.csd: ATS: One Partial of a Sound
; Oscar Pablo Di Liscia. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iamp      =         p4                       ; amplitude scaler
ifreq     =         p5                       ; frequency scaler
ipar      =         p6                       ; partial required
itab      =         p7                       ; audio table
iatsfile  =         p8                       ; ats file

idur      ATSinfo   iatsfile, 7              ; get duration

ktime     line      0, p3, idur              ; time pointer

kfreq, kamp ATSread   ktime, iatsfile, ipar  ; get frequency and amplitude values
aamp      interp    kamp                     ; interpolate amplitude values
afreq     interp    kfreq                    ; interpolate frequency values
aout      oscil3    aamp*iamp, afreq*ifreq, itab ; synthesize with amp and freq scaling

          outall    aout
          endin
</CsInstruments>
<CsScore>
; sine wave table
f 1 0 16384 10 1

;   start dur amp freq par tab atsfile
i 1 0     3   1   1    1   1   "flute-A5.ats"
i 1 0     .   .1  .    2   .   "flute-A5.ats"
i 1 0     .   1   .    3   .   "flute-A5.ats"
i 1 0     .   .1  .    4   .   "flute-A5.ats"
i 1 0     .   1   .    5   .   "flute-A5.ats"
i 1 0     .   .1  .    6   .   "flute-A5.ats"
i 1 0     .   1   .    7   .   "flute-A5.ats"
i 1 0     .   .1  .    8   .   "flute-A5.ats"
i 1 0     .   1   .    9   .   "flute-A5.ats"
i 1 0     .   .1  .    10  .   "flute-A5.ats"
e
</CsScore>
</CsoundSynthesizer>
