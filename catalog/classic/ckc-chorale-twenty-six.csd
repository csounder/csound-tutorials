<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ckc-chorale-twenty-six.csd: Brass Chorale in 26 Equal Steps
; Andrew Horner and Lydia Ayers. From The Csound Catalog: Cooking with Csound, by Horner and Ayers. Classic style.
; From the book Cooking with Csound by Horner and Ayers (A-R Editions): https://www.areditions.com/horner-cooking-with-csound-das018.html

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; wind.orc - general wavetable wind instrument (in the woodwind, brass & pitch subdirectories on CD-ROM)

giseed    =         .5
giwtsin   =         1
garev     init      0
; scaledeg.orc is not in the archive: these two instruments are rebuilt from its score
gidivs    init      12
          instr     1                            ; the number of equal steps in an octave
gidivs    =         p4
          endin

          instr     8                            ; general wavetable wind instrument
; parameters
; p4 overall amplitude scaling factor
; p5 scale degree, p6 octave: 1, 2, 4 or 8 times 65.4 Hz
; p7 percent vibrato depth, recommended values in range [0, 1]
; 0 = no vibrato, 1 = 1% vibrato depth
; p8 attack time in seconds, recommended values in range [.03, .1]
; p9 decay time in seconds, recommended values in range [.04, .2]
; p10 overall brightness / filter cutoff factor
; 1 -> least bright / lowest filter cutoff frequency (40 Hz)
; 9 -> brightest / highest filter cutoff frequency (10,240Hz)
; p11 wind instrument number (1 = piccolo, 2 = flute, etc.)
; ___________________________________________________________; initial variables
idur      =         p3                           ; duration
iamp      =         p4                           ; overall amplitude scaling factor
ifreq     =         65.4 * p6 * powoftwo(p5/gidivs) ; scale degree p5 in the octave p6
ivibd     =         abs(p7*ifreq/100.0)          ; vibrato depth relative to fund. freq
iatt      =         p8                           ; attack time
idec      =         p9                           ; decay time
ibrite    tablei    p10, 2                       ; lowpass filter cutoff frequency
itablno   table     p11, 3                       ; select first wavetable number for this
; instrument (in table 3)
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
; patedegs.sco - use with scaledeg.orc (in the pitch subdirectory on the CD-ROM)
; brass choral in 26-tone Equal Temperament
; uses cup-muted trumpet, trombone, horn and tuba designs

f 1 0 8193 -9 1 1.000 0  ; sine wave
f 2 0 16 -2 40 40 80 160 320 640 1280 2560 5120 10240 10240  ; filter cutoff table
f 3 0 64 -2 0 11 22 29 42 57 76 93 111 131 152 171 191 211 239 258 275 297 311  ; instr wt# table
f 4 0 5 -9 1 0.0 0  ; zero-amp sine wave

; wavetables for trumpet with cup mute
f 171 0 16384 -17 0 0 256 1 342 2 458 3 615 4 828 5  ; cup-muted trumpet wavetables
f 172 0 64 -2 173 174 175 55.800 176 177 178 10.923 179 180 181 4.264 182 183 184 5.406 185 186 187
    1.250 188 189 190 1.239
f 173 0 4097 -9 2 7.185 0 3 10.687 0
f 174 0 4097 -9 4 11.248 0 5 24.453 0 6 5.648 0 7 2.755 0
f 175 0 4097 -9 8 1.709 0 9 1.668 0 10 1.799 0 11 0.461 0 12 0.352 0 13 0.300 0 14 0.643 0 15 0.251
    0 16 2.326 0 17 2.222 0 18 1.773 0 19 1.033 0 20 0.598 0 21 0.430 0 22 0.690 0 23 0.325 0 24
    0.147 0 25 0.159 0 26 0.038 0 27 0.048 0 28 0.024 0 30 0.054 0 31 0.049 0 32 0.057 0 33 0.078 0
    34 0.200 0 35 0.168 0 36 0.109 0 37 0.074 0 38 0.195 0 39 0.091 0 40 0.041 0 42 0.049 0
f 176 0 4097 -9 2 2.628 0 3 4.112 0
f 177 0 4097 -9 4 3.323 0 5 0.637 0 6 0.421 0 7 0.785 0
f 178 0 4097 -9 8 0.503 0 9 0.161 0 10 0.359 0 11 0.482 0 12 1.210 0 13 1.522 0 14 0.566 0 15 0.241
    0 16 0.247 0 17 0.097 0 19 0.021 0 20 0.027 0 22 0.069 0 23 0.051 0 24 0.054 0 25 0.052 0 26
    0.116 0 27 0.059 0 28 0.071 0 29 0.044 0 30 0.025 0
f 179 0 4097 -9 2 3.326 0 3 0.639 0
f 180 0 4097 -9 4 0.451 0 5 0.086 0 6 0.191 0 7 0.507 0
f 181 0 4097 -10 0 0 0 0 0 0 0 0.157 0.326 0.046 0.038 0.036 0.106 0.048 0.048 0.027 0.022 0.020
f 182 0 4097 -9 2 4.440 0 3 0.658 0
f 183 0 4097 -9 4 0.589 0 5 0.110 0 6 0.349 0 7 0.782 0
f 184 0 4097 -9 8 0.211 0 9 0.507 0 10 0.131 0 11 0.111 0 12 0.097 0 13 0.100 0 14 0.122 0 15 0.053
    0 16 0.114 0 17 0.033 0 18 0.020 0
f 185 0 4097 -9 2 0.112 0 3 0.137 0
f 186 0 4097 -9 4 0.057 0 5 0.484 0 6 0.060 0 7 0.173 0
f 187 0 4097 -9 8 0.051 0 9 0.055 0 10 0.065 0 11 0.036 0 12 0.047 0 13 0.056 0
f 188 0 4097 -9 2 0.062 0 3 0.029 0
f 189 0 4097 -9 4 0.325 0 5 0.150 0 6 0.020 0 7 0.044 0
f 190 0 4097 -9 8 0.062 0 9 0.049 0 10 0.042 0 11 0.028 0

; wavetables for trombone
f 211 0 16384 -17 0 0 49 1 78 2 114 3 152 4 203 5 272 6 363 7 484 8  ; trombone wavetables
f 212 0 64 -2 213 214 215 1097.095 216 217 218 333.625 219 220 221 52.730 222 223 224 44.207 225 226
    227 16.212 228 229 230 11.992 231 232 233 10.655 234 235 236 2.527 237 238 4 1.441
f 213 0 4097 -9 2 6.250 0 3 9.625 0
f 214 0 4097 -9 4 15.625 0 5 16.500 0 6 19.875 0 7 18.125 0
f 215 0 4097 -10 0 0 0 0 0 0 0 16.875 46.500 48.000 66.125 74.375 47.125 44.500 32.625 45.000 54.750
    56.500 47.875 47.500 36.625 39.750 44.500 37.875 33.875 32.625 23.875 29.125 29.500 28.125
    29.625 22.250 24.750 38.125 36.625 30.375 23.125 19.625 18.750 16.750 19.750 15.875 14.250
    13.875 12.000 13.000 11.125 13.000 9.875 9.750 9.000 8.875 9.000 7.125 7.875 7.625 6.500 5.375
    6.000 6.000 4.250 4.625 4.625 4.375 3.750 4.000 3.875 3.125 3.250 3.500 3.125 3.000 2.875 3.125
    2.625 2.750 2.500 2.750 2.750 2.125 1.625 1.750 2.125 1.875 1.875 1.875 1.625 1.500 1.500 1.500
    1.375 1.375 1.250 1.250
f 216 0 4097 -9 2 2.483 0 3 3.763 0
f 217 0 4097 -9 4 6.934 0 5 8.465 0 6 10.877 0 7 12.769 0
f 218 0 4097 -10 0 0 0 0 0 0 0 24.484 11.435 22.587 22.086 22.754 26.312 19.037 18.337 19.727 15.371
    16.113 10.108 11.592 14.140 14.021 12.964 17.916 16.845 17.381 10.054 7.988 7.321 5.230 4.326
    4.511 3.824 3.549 3.398 3.250 2.375 1.952 2.044 1.147 1.710 0.725 0.694 0.712 0.343 0.667 0.334
    0.172 0.174 0.198 0.284 0.419 0.504 0.506 0.581 0.538 0.626 0.699 0.780 0.698 0.941 0.818 0.754
    0.771 0.820 0.929 0.861 0.854 0.910 0.932 0.769 0.921 0.818 0.966 0.924 0.848 0.867 0.782 0.770
    0.809 0.737 0.799 0.682 0.651 0.630 0.657 0.608 0.635 0.573 0.547 0.596 0.545 0.499
f 219 0 4097 -9 2 2.288 0 3 3.627 0
f 220 0 4097 -9 4 3.741 0 5 6.847 0 6 4.659 0 7 6.059 0
f 221 0 4097 -10 0 0 0 0 0 0 0 5.318 4.141 4.906 3.447 2.506 3.988 2.800 4.306 2.447 2.200 1.376
    1.541 1.647 1.035 1.106 0.765 0.682 0.718 0.553 0.435 0.459 0.259 0.282 0.141 0.224 0.188 0.188
    0.141 0.153 0.106 0.099 0.082 0.072 0.059 0.074 0.048 0.042 0.041 0.038 0 0.026 0.027 0 0.021
    0.021
f 222 0 4097 -9 2 2.336 0 3 3.832 0
f 223 0 4097 -9 4 5.788 0 5 4.676 0 6 5.923 0 7 5.964 0
f 224 0 4097 -10 0 0 0 0 0 0 0 4.695 2.915 3.063 4.612 3.124 2.738 2.422 1.780 1.378 1.392 1.441
    0.867 0.811 0.646 0.554 0.337 0.437 0.385 0.303 0.287 0.236 0.149 0.166 0.148 0.126 0.095 0.099
    0.082 0.072 0.059 0.074 0.048 0.042 0.041 0.038 0 0.026 0.027 0 0.021 0.021
f 225 0 4097 -9 2 2.109 0 3 3.239 0
f 226 0 4097 -9 4 2.557 0 5 3.340 0 6 1.898 0 7 1.943 0
f 227 0 4097 -10 0 0 0 0 0 0 0 1.743 1.664 1.013 0.708 0.691 0.628 0.412 0.371 0.292 0.262 0.249
    0.196 0.150 0.134 0.124 0.097 0.075 0.071 0.061 0.059 0.047 0.044 0.040 0.031 0.027 0.025 0.021
f 228 0 4097 -9 2 1.701 0 3 2.444 0
f 229 0 4097 -9 4 2.824 0 5 1.432 0 6 1.976 0 7 1.645 0
f 230 0 4097 -10 0 0 0 0 0 0 0 1.270 0.745 0.567 0.533 0.346 0.184 0.201 0.153 0.108 0.097 0.086
    0.075 0.059 0.048 0.043 0.038 0.030
f 231 0 4097 -9 2 1.978 0 3 4.767 0
f 232 0 4097 -9 4 2.309 0 5 1.417 0 6 1.233 0 7 0.801 0
f 233 0 4097 -10 0 0 0 0 0 0 0 0.493 0.382 0.301 0.178 0.163 0.151 0.095 0.074 0.062 0.041 0.035
    0.033 0.026
f 234 0 4097 -9 2 1.020 0 3 0.700 0
f 235 0 4097 -9 4 0.441 0 5 0.292 0 6 0.240 0 7 0.139 0
f 236 0 4097 -10 0 0 0 0 0 0 0 0.087 0.084 0.062 0.045 0.032 0.030 0.025
f 237 0 4097 -9 2 0.567 0 3 0.251 0
f 238 0 4097 -9 4 0.108 0 5 0.030 0

; wavetables for horn
f 275 0 2048 -17 0 0 85 1 114 2 153 3 204 4 272 5 364 6 486 7  ; horn wavetables
f 276 0 64 -2 277 278 279 52.476 280 281 282 18.006 283 284 285 11.274 286 287 288 6.955 289 290 291
    2.260 292 293 4 1.171 294 295 4 1.106 296 4 4 1.019
f 277 0 4097 -9 2 6.236 0 3 12.827 0
f 278 0 4097 -9 4 21.591 0 5 11.401 0 6 3.570 0 7 2.833 0
f 279 0 4097 -9 8 3.070 0 9 1.053 0 10 0.773 0 11 1.349 0 12 0.819 0 13 0.369 0 14 0.362 0 15 0.165
    0 16 0.124 0 18 0.026 0 19 0.042 0
f 280 0 4097 -9 2 3.236 0 3 6.827 0
f 281 0 4097 -9 4 5.591 0 5 2.401 0 6 1.870 0 7 0.733 0
f 282 0 4097 -9 8 0.970 0 9 0.553 0 10 0.373 0 11 0.549 0 12 0.319 0 13 0.119 0 14 0.092 0 15 0.045
    0 16 0.034 0
f 283 0 4097 -9 2 5.019 0 3 4.281 0
f 284 0 4097 -9 4 2.091 0 5 1.001 0 6 0.670 0 7 0.233 0
f 285 0 4097 -9 8 0.200 0 9 0.103 0 10 0.073 0 11 0.089 0 12 0.059 0 13 0.029 0
f 286 0 4097 -9 2 4.712 0 3 1.847 0
f 287 0 4097 -9 4 0.591 0 5 0.401 0 6 0.270 0 7 0.113 0
f 288 0 4097 -9 8 0.060 0 9 0.053 0 10 0.023 0
f 289 0 4097 -9 2 1.512 0 3 0.247 0
f 290 0 4097 -9 4 0.121 0 5 0.101 0 6 0.030 0 7 0.053 0
f 291 0 4097 -9 8 0.030 0
f 292 0 4097 -9 2 0.412 0 3 0.087 0
f 293 0 4097 -9 4 0.071 0 5 0.021 0
f 294 0 4097 -9 2 0.309 0 3 0.067 0
f 295 0 4097 -9 4 0.031 0
f 296 0 4097 -9 2 0.161 0 3 0.047 0

; wavetables for tuba
f 311 0 16384 -17 0 0 68 1 90 2 121 3 161 4 216 5  ; tuba wavetables
f 312 0 64 -2 313 314 315 13.556 316 317 318 13.193 319 320 321 2.961 322 323 324 2.392 325 326 4
    2.348 327 328 4 1.266
f 313 0 4097 -9 2 2.638 0 3 1.176 0
f 314 0 4097 -9 4 3.122 0 5 1.523 0 6 2.396 0 7 1.547 0
f 315 0 4097 -9 8 1.347 0 9 1.330 0 10 0.766 0 11 0.739 0 12 0.451 0 13 0.387 0 14 0.388 0 15 0.393
    0 16 0.298 0 17 0.232 0 18 0.172 0 19 0.152 0 20 0.077 0 21 0.063 0 22 0.097 0 23 0.039 0
f 316 0 4097 -9 2 3.183 0 3 3.822 0
f 317 0 4097 -9 4 2.992 0 5 2.243 0 6 1.999 0 7 1.053 0
f 318 0 4097 -9 8 0.742 0 9 0.501 0 10 0.377 0 11 0.369 0 12 0.288 0 13 0.288 0 14 0.216 0 15 0.130
    0 16 0.105 0 17 0.069 0 18 0.021 0
f 319 0 4097 -9 2 0.685 0 3 0.741 0
f 320 0 4097 -9 4 0.791 0 5 0.395 0 6 0.327 0 7 0.175 0
f 321 0 4097 -9 8 0.105 0 9 0.102 0 10 0.074 0 11 0.063 0 12 0.034 0
f 322 0 4097 -9 2 0.329 0 3 0.939 0
f 323 0 4097 -9 4 0.593 0 5 0.240 0 6 0.100 0 7 0.095 0
f 324 0 4097 -9 8 0.082 0 9 0.028 0
f 325 0 4097 -9 2 1.072 0 3 0.537 0
f 326 0 4097 -9 4 0.351 0 5 0.185 0 6 0.054 0 7 0.024 0
f 327 0 4097 -9 2 0.448 0 3 0.183 0
f 328 0 4097 -9 4 0.087 0 5 0.028 0

; Chord Progression in 26-tone Equal Temperament
; p1  p2    p3   p4
;   start dur divs
i 1 0     1   26

; P1    p2   p3   p4     p5    p6   p7       p8       p9       p10  p11
;   strt dur amp  degr octv vibr  att   dec   br inst
i 8 1    4   .232 0    1    0.000 0.130 0.100 5  18  ; tuba
i 8 1    2   .232 8    2    0.000 0.130 0.100 5  13  ; trombone
i 8 1    2   .232 15   4    0.000 0.130 0.100 5  16  ; horn
i 8 1    4   .232 0    8    0.000 0.130 0.100 5  11  ; trumpet with cup mute

i 8 3 2 .232 11 2 0.000 0.130 0.100 5 13  ; trombone
i 8 3 2 .232 18 4 0.000 0.130 0.100 5 16  ; horn

i 8 5 2 .232 3  1 0.000 0.130 0.100 5 18  ; tuba
i 8 5 2 .232 3  2 0.000 0.130 0.100 5 13  ; trombone
i 8 5 4 .232 15 4 0.000 0.130 0.100 5 16  ; horn
i 8 5 2 .232 25 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 7 4 .232 0 1 0.000 0.130 0.100 5 18  ; tuba
i 8 7 2 .232 8 2 0.000 0.130 0.100 5 13  ; trombone
i 8 7 1 .232 0 8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 8 1 .232 20 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 9 2 .232 11 2 0.000 0.130 0.100 5 13  ; trombone
i 8 9 2 .232 18 4 0.000 0.130 0.100 5 16  ; horn
i 8 9 2 .232 18 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 11 2 .232 3  1 0.000 0.130 0.100 5 18  ; tuba
i 8 11 2 .232 12 2 0.000 0.130 0.100 5 13  ; trombone
i 8 11 6 .232 15 4 0.000 0.130 0.100 5 16  ; horn
i 8 11 2 .232 25 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 13 4 .232 0 1 0.000 0.130 0.100 5 18  ; tuba
i 8 13 2 .232 8 2 0.000 0.130 0.100 5 13  ; trombone
i 8 13 2 .232 0 8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 15 2 .232 7  2 0.000 0.130 0.100 5 13  ; trombone
i 8 15 5 .232 16 4 0.000 0.130 0.100 5 16  ; horn
i 8 15 2 .232 21 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 17 2 .232 5  1 0.000 0.130 0.100 5 18  ; tuba
i 8 17 2 .232 9  2 0.000 0.130 0.100 5 13  ; trombone
i 8 17 2 .232 20 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 19 2 .232 2  1 0.000 0.130 0.100 5 18  ; tuba
i 8 19 4 .232 11 2 0.000 0.130 0.100 5 13  ; trombone
i 8 19 1 .232 16 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 20 1 .232 18 4 0.000 0.130 0.100 5 16  ; horn
i 8 20 3 .232 0  8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 21 2 .232 0  1 0.000 0.130 0.100 5 18  ; tuba
i 8 21 6 .232 19 4 0.000 0.130 0.100 5 16  ; horn

i 8 23 4 .232 4  1 0.000 0.130 0.100 5 18  ; tuba
i 8 23 2 .232 14 2 0.000 0.130 0.100 5 13  ; trombone
i 8 23 2 .232 24 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 25 2 .232 10 2 0.000 0.130 0.100 5 13  ; trombone
i 8 25 3 .232 0  8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 27 4 .232 0  1 0.000 0.130 0.100 5 18  ; tuba
i 8 27 2 .232 8  2 0.000 0.130 0.100 5 13  ; trombone
i 8 27 4 .232 15 4 0.000 0.130 0.100 5 16  ; horn

i 8 28 1 .232 25 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 29 4 .232 22 .5 0.000 0.130 0.100 5 18  ; tuba
i 8 29 2 .232 6  2  0.000 0.130 0.100 5 13  ; trombone
i 8 29 2 .232 22 4  0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 31 2 .232 1  2 0.000 0.130 0.100 5 13  ; trombone
i 8 31 2 .232 11 4 0.000 0.130 0.100 5 16  ; horn
i 8 31 4 .232 17 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 33 3 .232 0 1 0.000 0.130 0.100 5 18  ; tuba
i 8 33 2 .232 0 2 0.000 0.130 0.100 5 13  ; trombone
i 8 33 2 .232 6 4 0.000 0.130 0.100 5 16  ; horn

i 8 35 1 .232 7  2 0.000 0.130 0.100 5 13  ; trombone
i 8 35 2 .232 12 4 0.000 0.130 0.100 5 16  ; horn
i 8 35 2 .232 23 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 36 3 .232 5 1 0.000 0.130 0.100 5 18  ; tuba
i 8 36 3 .232 5 2 0.000 0.130 0.100 5 13  ; trombone

i 8 37 2 .232 13 4 0.000 0.130 0.100 5 16  ; horn
i 8 37 4 .232 0  8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 39 4 .232 0  1 0.000 0.130 0.100 5 18  ; tuba
i 8 39 2 .232 8  2 0.000 0.130 0.100 5 16  ; horn
i 8 39 2 .232 15 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 41 2 .232 7  2 0.000 0.130 0.100 5 13  ; trombone
i 8 41 5 .232 12 4 0.000 0.130 0.100 5 16  ; horn
i 8 41 4 .232 23 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 43 2 .232 5 1 0.000 0.130 0.100 5 18  ; tuba
i 8 43 2 .232 5 2 0.000 0.130 0.100 5 13  ; trombone

i 8 45 2 .232 3  1 0.000 0.130 0.100 5 18  ; tuba
i 8 45 2 .232 3  2 0.000 0.130 0.100 5 13  ; trombone
i 8 45 2 .232 25 4 0.000 0.130 0.100 5 11  ; trumpet with cup mute

i 8 46 5 .232 15 4 0.000 0.130 0.100 5 16  ; horn

i 8 47 4 .232 0 1 0.000 0.130 0.100 5 18  ; tuba
i 8 47 4 .232 8 2 0.000 0.130 0.100 5 13  ; trombone
i 8 47 4 .232 0 8 0.000 0.130 0.100 5 11  ; trumpet with cup mute

; reverb
; p1    p2    p3  p4      p5      p6
;     start dur revtime %reverb gain
i 194 .5    51  1.5     .1      1.0
end
</CsScore>
</CsoundSynthesizer>
