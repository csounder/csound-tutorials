<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3708.csd: Harmonics and a Heartbeat
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     8                 ; ELEVEN HARMONICS, SHAPED BY A HEART
kfreq     =         p5                ; P5: FIRST HARMONIC
interw    =         p6                ; P6: DEPTH OF THE PITCH MOVEMENT (1 TO 4/3)
iff       =         p7                ; P7: SHAPE OF EACH HARMONIC
ibal      =         p8                ; P8: PANORAMA (FROM LEFT)
iampl     =         p9                ; P9: MAX AMPLITUDE
ifa       =         p10               ; P10: AMPLITUDE FUNCTION
a1        soundin   p4                ; P4: THE SOUND FILE
; ELEVEN FILTERS TAKE THE HEART APART, AND RMS SMOOTHS EACH PART
aamp1     reson     a1/5, kfreq, kfreq, 2
kampp1    rms       aamp1
aamp2     reson     a1/5, 2*kfreq, kfreq, 2
kampp2    rms       aamp2
aamp3     reson     a1/5, 3*kfreq, kfreq, 2
kampp3    rms       aamp3
aamp4     reson     a1/5, 4*kfreq, kfreq, 2
kampp4    rms       aamp4
aamp5     reson     a1/5, 5*kfreq, kfreq, 2
kampp5    rms       aamp5
aamp6     reson     a1/5, 6*kfreq, kfreq, 2
kampp6    rms       aamp6
aamp7     reson     a1/5, 7*kfreq, kfreq, 2
kampp7    rms       aamp7
aamp8     reson     a1/5, 8*kfreq, kfreq, 2
kampp8    rms       aamp8
aamp9     reson     a1/5, 9*kfreq, kfreq, 2
kampp9    rms       aamp9
aamp10    reson     a1/5, 10*kfreq, kfreq, 2
kampp10   rms       aamp10
aamp11    reson     a1/5, 11*kfreq, kfreq, 2
kampp11   rms       aamp11
; THE HARMONICS ARE IN TWO GROUPS THAT MOVE IN OPPOSITE DIRECTIONS
kfreq1    expseg    1, p3/4, interw, p3/4, 1, p3/4, 1/interw, p3/4, 1
kfreq2    expseg    1, p3/4, 1/interw, p3/4, 1, p3/4, interw, p3/4, 1
kf1       =         1*kfreq*kfreq1
askl1     oscil     kampp1, kf1, iff
aout1     reson     askl1, kf1, kfreq/100, 1
kf2       =         2*kfreq*kfreq2
askl2     oscil     kampp2, kf2, iff
aout2     reson     askl2, kf2, kfreq/100, 1
kf3       =         3*kfreq*kfreq2
askl3     oscil     kampp3, kf3, iff
aout3     reson     askl3, kf3, kfreq/100, 1
kf4       =         4*kfreq*kfreq1
askl4     oscil     kampp4, kf4, iff
aout4     reson     askl4, kf4, kfreq/100, 1
kf5       =         5*kfreq*kfreq1
askl5     oscil     kampp5, kf5, iff
aout5     reson     askl5, kf5, kfreq/100, 1
kf6       =         6*kfreq*kfreq2
askl6     oscil     kampp6, kf6, iff
aout6     reson     askl6, kf6, kfreq/100, 1
kf7       =         7*kfreq*kfreq2
askl7     oscil     kampp7, kf7, iff
aout7     reson     askl7, kf7, kfreq/100, 1
kf8       =         8*kfreq*kfreq1
askl8     oscil     kampp8, kf8, iff
aout8     reson     askl8, kf8, kfreq/100, 1
kf9       =         9*kfreq*kfreq1
askl9     oscil     kampp9, kf9, iff
aout9     reson     askl9, kf9, kfreq/100, 1
kf10      =         10*kfreq*kfreq2
askl10    oscil     kampp10, kf10, iff
aout10    reson     askl10, kf10, kfreq/100, 1
kf11      =         11*kfreq*kfreq2
askl11    oscil     kampp11, kf11, iff
aout11    reson     askl11, kf11, kfreq/100, 1
aout      =         aout1+aout2+aout3+aout4+aout5+aout6+aout7+aout8+aout9+aout10+aout11
kampl     oscil     iampl, 1/p3, ifa
          outch     1, aout*kampl*ibal*.55, 2, aout*kampl*(1-ibal)*.55
          endin
</CsInstruments>
<CsScore>
f114 0  256   10 1                     ; SINE
f127 0  256   7 0 32 1 128 1 64 1 32 0 ; FADE IN AND OUT

; ONE TONE
; ins  strt  dur  file        freq   move    shape  pan  amp  ampfn
i 8    0     11   "v94.flac"  110    1       114    .5   1    127

; A MAJOR TRIAD, AND THE HARMONICS MOVE BY A FOURTH
; ins  strt  dur  file        freq   move    shape  pan  amp  ampfn
i 8    11.5  11   "v94.flac"  110    1.3333  114    .7   1    127
i 8    11.5  11   "v94.flac"  137.5  1.3333  114    .3   1    127
i 8    11.5  11   "v94.flac"  165    1.3333  114    .5   1    127
</CsScore>
</CsoundSynthesizer>
