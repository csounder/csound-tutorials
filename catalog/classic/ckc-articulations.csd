<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ckc-articulations.csd: Five Ways to Shape a Note
; Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Classic style.
; From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; season.orc (in the season subdirectory on the CD-ROM)

; instr 15  - wind.orc instrument - used in grace.sco
; instr 102 - articulation instrument
; instr 107 - dynamic levels and beat scaling instrument
; instr 103 - instrument with dynamic changes
; instr 104 - slur instrument
; instr 105 - trill instrument
; instr 106 - tremolo instrument
; instr 194 - reverb

gibaseamp =         1000                         ; global base amplitudefor pp (i107)
giampfact =         1.5                          ; global amplitude scaling factor (i107)
gibeatsc  =         .9                           ; global beat scaling factor (i107)
giseed    =         .5
giwtsin   =         1
garev     init      0
          instr     102                          ; general wavetable wind instrument with articulation
; parameters
; p4 overall amplitude scaling factor
; p5 pitch in Hertz
; p6 percent vibrato depth, recommended values in range [0, 1]
; 0 = no vibrato, 1 = 1% vibrato depth
; p7 attack time in seconds, recommended values in range [.03, .1]
; p8 decay time in seconds, recommended values in range [.04, .2]
; p9 overall brightness / filter cutoff factor
; 1 -> least bright / lowest filter cutoff frequency (40 Hz)
; 9 -> brightest / highest filter cutoff frequency (10,240Hz)
; p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
; p11 articulation type (0=sustain, 1=cresc, 2=decr, 3=fp, 4=swell)
; ___________________________________________________________; initial variables
idur      =         p3                           ; duration
iamp      =         p4                           ; overall amplitude scaling factor
ifreq     =         p5                           ; pitch in Hertz
ivibd     =         abs(p6*ifreq/100.0)          ; vibrato depth relative to fund. freq
iatt      =         p7                           ; attack time
idec      =         p8                           ; decay time
ibrite    tablei    p9, 2                        ; lowpass filter cutoff frequency
itablno   table     p10, 3                       ; select first wavetable number for this
; instrument (in table 3)
iartic    =         p11                          ; articulation type
isus      =         idur - iatt - idec - .005    ; sustain time
ivibr1    =         2.5 + giseed
giseed    =         frac(giseed*105.947)
ivibr2    =         4.5 + giseed
giseed    =         frac(giseed*105.947)
iphase    =         giseed                       ; use same phase for all wavetables
giseed    =         frac(giseed*105.947)
; ___________________________________________________________; range-specific variables
irange    table     ifreq, itablno               ; frequency range of current note
itabl2    =         itablno + 1
iwt1      =         1                            ; wavetable numbers
iwt2      table     (irange*4), itabl2
iwt3      table     (irange*4)+1, itabl2
iwt4      table     (irange*4)+2, itabl2
inorm     table     (irange*4)+3, itabl2         ; normalization factor
; ___________________________________________________________; vibrato block
kvibd     linseg    .1, .8*idur, 1, .2*idur, .7  ; vibrato
kvibd     =         kvibd * ivibd                ; vibrato depth
kvibrat   linseg    ivibr1, idur, ivibr2         ; time-varying vibrato rate
kvib      oscil     kvibd, kvibrat, 1
kfreq     =         ifreq + kvib
; ___________________________________________________________; amplitude envelopes
          if iartic = 0 goto artic0
          if iartic = 1 goto artic1
          if iartic = 2 goto artic2
          if iartic = 3 goto artic3
          if iartic = 4 goto artic4
artic0:                                          ; sustained articulation
amp1      linseg    0, .001, 0, .5*iatt, .5, .5*iatt, .9, .5*isus, 1, .5*isus, .9, .5*idec, .3, .5*idec, 0, 1, 0
          goto articend
artic1:                                          ; cresc. articulation
amp1      linseg    0, .001, 0, .5*iatt, .2, .5*iatt, .5, .5*isus, .7, .4*isus, 1, .1*isus, .9, .5*idec, .4, .5*idec, 0, 1, 0
          goto articend
artic2:                                          ; decr. articulation
amp1      linseg    0, .001, 0, .5*iatt, .6, .5*iatt, 1, .5*isus, .7, .5*isus, .5, .5*idec, .2, .5*idec, 0, 1, 0
          goto articend
artic3:                                          ; fp articulation
amp1      linseg    0, .001, 0, .5*iatt, .6, .5*iatt, 1, .1*isus, .7, .4*isus, .5, .5*isus, .45, .5*idec, .2, .5*idec, 0, 1, 0
          goto articend
artic4:                                          ; swell articulation
amp1      linseg    0, .001, 0, .5*iatt, .2, .5*iatt, .5, .5*isus, 1, .5*isus, .5, .5*idec, .4, .5*idec, 0, 1, 0
articend:
amp2      =         amp1 * amp1
amp3      =         amp2 * amp1
amp4      =         amp3 * amp1
; ___________________________________________________________; wavetable lookup
awt1      oscili    amp1, kfreq, iwt1, iphase
awt2      oscili    amp2, kfreq, iwt2, iphase
awt3      oscili    amp3, kfreq, iwt3, iphase
awt4      oscili    amp4, kfreq, iwt4, iphase
asig      =         (awt1+awt2+awt3+awt4)*iamp/inorm
afilt     tone      asig, ibrite                 ; lowpass filter for brightness control
asig      balance   afilt, asig
garev     =         garev + asig                 ; send signal to global reverberator
; out     asig                                      ; DO NOT OUTPUT asig
          endin

          instr     194                          ; global reverberation instrument
; parameters
; p4 reverb time
; p5 % of reverb relative to source signal
; p6 gain to control the final amplitude of the signal
idur      =         p3
irevtime  =         p4                           ; set duration of reverb time
ireverb   =         p5                           ; percent for reverberated signal
igain     =         p6                           ; gain for the final signal amplitude
ireverb   =         (ireverb > .99 ? .99 : ireverb) ; check limit
ireverb   =         (ireverb < 0 ? 0 : ireverb)  ; check limit
iacoustic =         1 - ireverb                  ; percent for acoustic signal
p3        =         p3 + irevtime + .1           ; lengthen p3 to include reverb time

ac1       comb      garev, irevtime, .0297
ac2       comb      garev, irevtime, .0371
ac3       comb      garev, irevtime, .0411
ac4       comb      garev, irevtime, .0437
acomb     =         ac1 + ac2 + ac3 + ac4
ap1       alpass    acomb, .09683, .005
arev      alpass    ap1, .03292, .0017
aout      =         (iacoustic * garev) + (ireverb * arev) ; mix the signal
          outall    aout * igain                 ; attenuate and output the signal
garev     =         0                            ; set garev to 0 to prevent feedback
          endin
</CsInstruments>
<CsScore>
; artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

f 1 0 8193 -9 1 1.000 0  ; sine wave
f 2 0 16 -2 40 40 80 160 320 640 1280 2560 5120 10240 10240  ; filter cutoff table
f 3 0 64 -2 0 11 22 29 42 57 76 93 111 131 152 171 191 211 239 258 275 297 311  ; instr wt# table
f 4 0 5 -9 1 0.0 0  ; zero-amp sine wave

f 11 0 16384 -17 0 0 843 1 1202 2 1696 3 2400 4  ; piccolo wavetables
f 12 0 64 -2 13 14 15 .990 16 17 4 .89 18 19 4 .941 20 4 4 .99 21 4 4 .996
f 13 0 8193 -9 2 0.151 0 3 0.234 0
f 14 0 8193 -9 4 0.145 0 5 0.039 0 6 0.022 0 7 0.014 0
f 15 0 8193 -9 8 0.012 0 9 0.022 0
f 16 0 8193 -9 2 0.078 0 3 0.159 0
f 17 0 8193 -9 4 0.039 0 5 0.028 0
f 18 0 8193 -9 2 0.040 0 3 0.079 0
f 19 0 8193 -9 4 0.020 0 5 0.012 0
f 20 0 8193 -9 2 0.030 0 3 0.015 0
f 21 0 8193 -9 2 0.019 0 3 0.009 0

; artic.sco - use with season.orc (in the season subdirectory on the CD-ROM)

; P1    p2  p3  p4      p5     p6   p7      p8      p9  p10 p11
;     st dur amp  Hertz vibr att   dec   br ins artic
i 102 0  2   .854 740   0    0.116 0.100 9  1   0  ; sustain
i 102 2  2   .854 740   0    0.116 0.100 9  1   1  ; cresc
i 102 4  2   .854 740   0    0.116 0.100 9  1   2  ; decr
i 102 6  2   .854 740   0    0.116 0.100 9  1   3  ; fp
i 102 8  2   .854 740   0    0.116 0.100 9  1   4  ; swell

; reverb
; p1   p2  p3  p4      p5      p6
;     st dur revtime %reverb gain
i 194 0  10  0       0       1.0
end
</CsScore>
</CsoundSynthesizer>
