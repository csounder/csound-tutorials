<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ckc-piccolo-ratios.csd: A Scale of Whole-Number Ratios
; Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Classic style.
; From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; custom.orc - general wavetable wind instrument with custom pitch in Octave.Pitch Class
; (in the pitch subdirectory on the CD-ROM)

giseed    =         .5
giwtsin   =         1
garev     init      0
          instr     7                                           ; general wind instrument with custom pitch in Octave.Pitch Class
; parameters
; p4 overall amplitude scaling factor
; p5 custom pitch in Octave.Pitch Class
; p6 percent vibrato depth, recommended values in range [0, 1]
; 0 = no vibrato, 1 = 1% vibrato depth
; p7 attack time in seconds, recommended values in range [.03, .1]
; p8 decay time in seconds, recommended values in range [.04, .2]
; p9 overall brightness / filter cutoff factor
; 1 -> least bright / lowest filter cutoff frequency (40 Hz)
; 9 -> brightest / highest filter cutoff frequency (10,240Hz)
; p10 wind instrument number (1 = piccolo, 2 = flute, etc.)
; ___________________________________________________________; initial variables
idur      =         p3                                          ; duration
iamp      =         p4                                          ; overall amplitude scaling factor
ipitch    =         frac(p5)                                    ; fractional part from octave.pitch class
ioct      =         int(p5)                                     ; integer part from octave.pitch class
ivibfac   =         p6                                          ; percent vibrato depth
iatt      =         p7                                          ; attack time
idec      =         p8                                          ; decay time
ibrite    tablei    p9, 2                                       ; lowpass filter cutoff frequency
itablno   table     p10, 3                                      ; select first wavetable number for this
; instrument (in table 3)
; octave
ifreq     =         0
ifreq     =         (ioct =  4 ?   16.35 : ifreq)               ; C0
ifreq     =         (ioct =  5 ?   32.7  : ifreq)               ; C1
ifreq     =         (ioct =  6 ?   65.4  : ifreq)               ; C2
ifreq     =         (ioct =  7 ?  130.8  : ifreq)               ; C3
ifreq     =         (ioct =  8 ?  261.6  : ifreq)               ; C4
ifreq     =         (ioct =  9 ?  523.2  : ifreq)               ; C5
ifreq     =         (ioct = 10 ? 1046.4  : ifreq)               ; C6
ifreq     =         (ioct = 11 ? 2092.8  : ifreq)               ; C7
ifreq     =         (ioct = 12 ? 4185.6  : ifreq)               ; C8
ifreq     =         (ioct = 13 ? 8371.2  : ifreq)               ; C9

; pitch (1/1 is the default)
ifreq     =         (ipitch >= .005 && ipitch < .015 ? ifreq * 1.0667  : ifreq) ; 16/15
ifreq     =         (ipitch >= .015 && ipitch < .025 ? ifreq * 1.125   : ifreq) ; 9/8
ifreq     =         (ipitch >= .025 && ipitch < .035 ? ifreq * 1.2     : ifreq) ; 6/5
ifreq     =         (ipitch >= .035 && ipitch < .045 ? ifreq * 1.25    : ifreq) ; 5/4
ifreq     =         (ipitch >= .045 && ipitch < .055 ? ifreq * 1.3333  : ifreq) ; 4/3
ifreq     =         (ipitch >= .055 && ipitch < .065 ? ifreq * 1.4     : ifreq) ; 7/5
ifreq     =         (ipitch >= .065 && ipitch < .075 ? ifreq * 1.5     : ifreq) ; 3/2
ifreq     =         (ipitch >= .075 && ipitch < .085 ? ifreq * 1.6     : ifreq) ; 8/5
ifreq     =         (ipitch >= .085 && ipitch < .095 ? ifreq * 1.6667  : ifreq) ; 5/3
ifreq     =         (ipitch >= .095 && ipitch < .105 ? ifreq * 1.8     : ifreq) ; 9/5
ifreq     =         (ipitch >= .105 && ipitch < .115 ? ifreq * 1.875   : ifreq) ; 15/8

ivibd     =         abs(ivibfac*ifreq/100.0)                    ; calculate vibrato depth relative to fundamental freq

isus      =         idur - iatt - idec - .005                   ; sustain time
ivibr1    =         2.5 + giseed
giseed    =         frac(giseed*105.947)
ivibr2    =         4.5 + giseed
giseed    =         frac(giseed*105.947)
iphase    =         giseed                                      ; use same phase for all wavetables
giseed    =         frac(giseed*105.947)
; ___________________________________________________________; range-specific variables
irange    table     ifreq, itablno                              ; frequency range of current note
itabl2    =         itablno + 1
iwt1      =         1                                           ; wavetable numbers
iwt2      table     (irange*4), itabl2
iwt3      table     (irange*4)+1, itabl2
iwt4      table     (irange*4)+2, itabl2
inorm     table     (irange*4)+3, itabl2                        ; normalization factor
; ___________________________________________________________; vibrato block
kvibd     linseg    .1, .8*idur, 1, .2*idur, .7                 ; vibrato
kvibd     =         kvibd * ivibd                               ; vibrato depth
kvibrat   linseg    ivibr1, idur, ivibr2                        ; time-varying vibrato rate
kvib      oscil     kvibd, kvibrat, 1
kfreq     =         ifreq + kvib
; ___________________________________________________________; amplitude envelopes
amp1      linseg    0, .001, 0, .5*iatt, .5, .5*iatt, .9, .5*isus, 1, .5*isus, .9, .5*idec, .3, .5*idec, 0, 1, 0
amp2      =         amp1 * amp1
amp3      =         amp2 * amp1
amp4      =         amp3 * amp1
; ___________________________________________________________; wavetable lookup
awt1      oscili    amp1, kfreq, iwt1, iphase
awt2      oscili    amp2, kfreq, iwt2, iphase
awt3      oscili    amp3, kfreq, iwt3, iphase
awt4      oscili    amp4, kfreq, iwt4, iphase
asig      =         (awt1+awt2+awt3+awt4)*iamp/inorm
afilt     tone      asig, ibrite                                ; lowpass filter for brightness control
asig      balance   afilt, asig
garev     =         garev + asig                                ; send signal to global reverberator
; out     asig                                      ; DO NOT OUTPUT asig
          endin

          instr     194                                         ; global reverberation instrument
; parameters
; p4 reverb time
; p5 % of reverb relative to source signal
; p6 gain to control the final amplitude of the signal
idur      =         p3
irevtime  =         p4                                          ; set duration of reverb time
ireverb   =         p5                                          ; percent for reverberated signal
igain     =         p6                                          ; gain for the final signal amplitude
ireverb   =         (ireverb > .99 ? .99 : ireverb)             ; check limit
ireverb   =         (ireverb < 0 ? 0 : ireverb)                 ; check limit
iacoustic =         1 - ireverb                                 ; percent for acoustic signal
p3        =         p3 + irevtime + .1                          ; lengthen p3 to include reverb time

ac1       comb      garev, irevtime, .0297
ac2       comb      garev, irevtime, .0371
ac3       comb      garev, irevtime, .0411
ac4       comb      garev, irevtime, .0437
acomb     =         ac1 + ac2 + ac3 + ac4
ap1       alpass    acomb, .09683, .005
arev      alpass    ap1, .03292, .0017
aout      =         (iacoustic * garev) + (ireverb * arev)      ; mix the signal
          outall    aout * igain                                ; attenuate and output the signal
garev     =         0                                           ; set garev to 0 to prevent feedback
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

; score written for this library
; a scale of whole-number ratios, then a melody in it
i 7   0     .5    .244 9.00  0  .05 .08 9 1
i 7   0.45  .5    .244 9.01  0  .05 .08 9 1
i 7   0.9   .5    .244 9.02  0  .05 .08 9 1
i 7   1.35  .5    .244 9.03  0  .05 .08 9 1
i 7   1.8   .5    .244 9.04  0  .05 .08 9 1
i 7   2.25  .5    .244 9.05  0  .05 .08 9 1
i 7   2.7   .5    .244 9.06  0  .05 .08 9 1
i 7   3.15  .5    .244 9.07  0  .05 .08 9 1
i 7   3.6   .5    .244 9.08  0  .05 .08 9 1
i 7   4.05  .5    .244 9.09  0  .05 .08 9 1
i 7   4.5   .5    .244 9.10  0  .05 .08 9 1
i 7   4.95  .5    .244 9.11  0  .05 .08 9 1
i 7   5.4   .5    .244 10.00 0  .05 .08 9 1
i 7   6.25  0.525 .244 9.07  .5 .05 .1  9 1
i 7   6.75  0.525 .244 9.04  .5 .05 .1  9 1
i 7   7.25  0.525 .244 9.00  .5 .05 .1  9 1
i 7   7.75  0.525 .244 9.04  .5 .05 .1  9 1
i 7   8.25  1.05  .244 9.07  .5 .05 .1  9 1
i 7   9.25  0.525 .244 9.06  .5 .05 .1  9 1
i 7   9.75  0.525 .244 9.07  .5 .05 .1  9 1
i 7   10.25 1.05  .244 9.10  .5 .05 .1  9 1
i 7   11.25 0.525 .244 9.09  .5 .05 .1  9 1
i 7   11.75 0.525 .244 9.07  .5 .05 .1  9 1
i 7   12.25 1.68  .244 10.00 .5 .05 .1  9 1
i 194 0     13.85 1    .1    1
e
</CsScore>
</CsoundSynthesizer>
