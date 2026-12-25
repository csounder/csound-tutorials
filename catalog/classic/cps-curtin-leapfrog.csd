<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-curtin-leapfrog.csd: Leapfrog
; Steven Curtin. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; leapfrog.orc

garvbsig  init      0                                  ; MAKE ZERO AT ORCH INIT TIME
gadelsig  init      0

; MAIN MIDRANGE INSTRUMENT
          instr     1
kaz       =         p6
kel       =         0
irvbgain  =         .5 * p4

kenv      linseg    0, p3 / 2, p4 * .5, p3 / 2, 0      ; AMPLITUDE ENVELOPE

asrc      soundin   "frogpeak.aif", p5
asrc      =         asrc*32768
aleft, aright hrtfer    asrc * kenv, kaz, kel, "HRTFcompact"
garvbsig  =         garvbsig + asrc * irvbgain
          outs      (aleft*250)/59578, (aright*250)/59578
          endin

; ENVELOPE FOLLOWING "BIRDS" INSTRUMENT
          instr     2
ipan      =         p4
ipos1     =         p6
ipos2     =         p7
ipos3     =         3.0
asrc      diskin    "frogpeak.aif", 0.1, ipos1
asrc      =         asrc*32768
asrc2     diskin    "frogpeak.aif", 0.1, ipos2
asrc2     =         asrc2*32768
aenv      follow    asrc, .008
kenv      downsamp  aenv
kpo       port      kenv, .01
kpo       =         (kpo * 5.0) - 10000.0
kpo       =         (kpo > 0 ? kpo :  0.0)
aenv2     follow    asrc2, .001
kenv2     downsamp  aenv2
kpo2      port      kenv2, .05
afreq     =         p5 + (kpo2 * 10.0)
asig      oscili    kpo, afreq, 2                      ; AUDIO OSCILLATOR
gadelsig  =         gadelsig + asig * 0.25
          outs      (asig*ipan)/59578, (asig*(1.0-ipan))/59578 ; send signal to channel 1
          endin

          instr     3
again     =         p4
apan      =         p5
awarp     =         p6
aresamp   =         p7
isampfun  =         3
iwindfun  =         4
ibeg      =         0
iwindsize =         4096
iwindrand =         10
ioverlap  =         20
asig, acmp sndwarp   1.0, awarp, aresamp, isampfun, ibeg, iwindsize, iwindrand, ioverlap, iwindfun, 0
abal      balance   asig, acmp
          outs      (abal * again * apan)/59578, (abal * again * (1.0 - apan))/59578
          endin

          instr     98                                 ; GLOBAL MTAP DELAY
afdbk     =         0
afdbk2    =         0
adel      delay     gadelsig + afdbk, 0.1
adel2     delay     adel + afdbk2, 0.12
adel3     delay     adel2, 0.14
afdbk     =         adel3 * .75
afdbk2    =         adel3 * .75
          outs      (adel+adel2)/59578, (adel+adel3)/59578
gadelsig  =         0                                  ; THEN CLEAR IT
          endin

          instr     99                                 ; GLOBAL REVERB
irvbtime  =         p4
idel1     =         0.5
idel2     =         0.75
idel3     =         0.45
idel4     =         0.8
afb       =         0
arev      reverb    garvbsig, irvbtime                 ; put global signal into reverb
; adump   delayr    1                        ; SET MAXIMUM DISTANCE
asig1     delay     garvbsig + afb + arev * .1, idel1  ; MULTITAPDELAY
asig2     delay     garvbsig + afb + arev * .1, idel2  ; MULTITAPDELAY
asig3     delay     garvbsig + afb + arev * .1, idel3  ; MULTITAPDELAY
asig4     delay     garvbsig + afb + arev * .1, idel4  ; MULTITAPDELAY
afb       =         ( asig1 + asig2 + asig3 + asig4 ) * .75
; delayw  garvbsig                           ; SEND TO DELAY LINE
          outs      (asig1+asig2*.25+asig3*.75)/59578, (asig4+asig2*.75+asig3*.25)/59578
; aleft1,aright1 hrtfer  asig1 + afb, 45.0, 10.0, "HRTFcmpt.dat"
; aleft2,aright2 hrtfer  asig2, 135.0, 10.0, "c:\sound\csound\HRTFcmpt.dat"
; aleft3,aright3 hrtfer  asig3, 225.0, 10.0, "c:\sound\csound\HRTFcmpt.dat"
; aleft4,aright4 hrtfer  asig4, 315.0, 10.0, "c:\sound\csound\HRTFcmpt.dat"
; outs      aleft1 + aleft2 + aleft3 + aleft4, aright1 + aright2 + aright3 + aright4
garvbsig  =         0                                  ; THEN CLEAR IT
          endin
</CsInstruments>
<CsScore>
; leapfrog.sco for env hrtfer

; note - there is only 1 HRTF for 90 deg. elevation in MIT's measurements
; this may cause unpredictable results (see i-time event #3)

; f  #  time  size  1  filcod       skiptime  channel format
; f   1  0  1024  1  "frogpeak.aif"  12.5      0      0
f 2 0 256 10 1
f 3 0 32768 1 "frogpeak.aif" 4.830 0 0
f 4 0 4096 9 .5 1 0

; this version uses fixed azimuth and elevation for testing
; negative values specify positions/movement on/to the left
; positive values specify positions/movement on/to the right
; 0 degrees azimuth is infront, 180 is in back
; HRTFs for elevation range from 40 degrees below (-40) to 90 degrees above (90)
; 0 degrees azimuth/elevation specifies the position directly ahead of the listener
; at a distance of 1.4 meters (the distance used in MIT's HRTFs)

;  ins     strt dur  rvbtime                   ; global reverb
i 99 0.0 65.0 8.6  ; main granular reverb/delay
i 98 0.0 65.0 5.6  ; birds delay
;     p2      p3       p4        p5       p6
; i1 time    dur      amp       fpos     angle
; intro
i 1 0.0360000 1.213500 0.3955000 6.732000 -111.2400
i 1 0.3420000 1.212500 0.4472500 25.80600 96.48002
i 1 0.5740000 1.486000 0.7270000 11.28600 150.4800
i 1 1.612000  1.095000 0.6872500 46.92601 34.20001
i 1 1.140000  1.228000 0.4795000 27.45600 14.40001
i 1 0.9880000 1.296500 0.6985000 7.722000 54.36002
i 1 1.428000  1.359000 0.6745000 8.514000 -159.4800
i 1 1.208000  1.201000 0.5357501 17.49000 -59.04000
i 1 0.7840000 1.055500 0.4210000 15.84000 18.36000
i 1 0.5420000 1.043500 0.9212500 9.504000 -156.6000
i 1 0.4620000 1.064500 0.7652500 62.50201 -70.92000
i 1 0.0400000 1.473500 0.7135000 12.67200 142.9200
i 1 1.876000  1.016000 0.2785000 22.24200 153.0000
i 1 0.7860000 1.117000 0.3767500 28.11600 -124.9200
i 1 0.8360001 1.235500 0.4037500 1.056000 -6.119995
i 1 1.140000  1.139000 0.9505000 37.48800 -163.4400
i 1 1.820000  1.055500 0.2980000 47.85000 42.48000
i 1 0.0000000 1.306000 0.7652500 10.95600 -70.56001
i 1 0.2040000 1.129500 0.6782500 64.41600 63.36000
i 1 0.0400000 1.049000 0.4150000 47.65200 106.9200
; main section
i 1 10.48000 4.243500 0.9130000 17.96100 118.8000
i 1 19.32000 4.025000 0.9722500 32.69500 -122.7600
i 1 14.44000 4.129500 0.6167500 24.54500 -104.7600
i 1 15.36000 4.180000 0.7120000 25.57700 -30.23999
i 1 7.920000 4.276000 0.4937500 13.75100 -173.8800
i 1 19.28000 4.312500 0.8230000 31.89500 39.24001
i 1 20.96000 4.243500 0.9332500 34.96800 57.96001
i 1 37.16000 4.134000 0.6347500 62.24300 -29.16000
i 1 6.760000 4.473501 0.6002500 11.68900 136.8000
i 1 35.56000 4.333500 0.3287500 59.58900 105.8400
i 1 6.720000 4.103500 0.2815000 11.45100 129.9600
i 1 6.800000 4.137500 0.6632500 12.10700 25.56000
i 1 35.20000 4.280000 0.7277500 58.31900 -45.72000
i 1 33.76000 4.376000 0.4390000 56.22300 -142.2000
i 1 4.840000 4.468500 0.5005000 8.283000 138.9600
i 1 34.92000 4.041500 0.7165000 58.05501 140.0400
i 1 11.32000 4.267500 0.5605001 18.73900 71.64000
i 1 29.48000 4.354500 0.7892500 48.98800 -114.1200
i 1 18.48000 4.220500 0.6175000 30.56700 -156.9600
i 1 2.160000 4.323500 0.8995000 3.719000 49.32001
i 1 23.28000 4.130000 0.7187500 38.93000 -68.04000
i 1 8.360001 4.308500 0.4555000 13.89300 150.4800
i 1 20.76000 4.367500 0.5972500 35.09200 170.2800
i 1 39.12000 4.084000 0.7547500 65.41800 -60.84000
i 1 9.160000 4.188000 0.5117500 15.48700 148.3200
i 1 6.040000 4.401500 0.9482500 10.69900 -18.00000
i 1 34.80000 4.042500 0.5927500 58.39700 -20.88001
i 1 6.440000 4.050000 0.7630000 11.28600 85.68000
i 1 37.12000 4.387500 0.9355000 61.89200 -15.84000
i 1 28.12000 4.422500 0.9677500 46.84800 -118.0800
; reverse
i 1 58.18000 4.375000 0.6550001 0.906    -89.64002
i 1 53.94000 4.238500 0.9775000 22.15300 150.4800
i 1 55.58000 4.210000 0.4487500 15.17100 -59.04000
i 1 50.84000 4.383500 0.4345000 31.66800 149.7600
i 1 44.08000 4.254500 0.2695000 54.38100 -146.8800
i 1 47.18000 4.096000 0.9842500 43.28100 -0.3600006
i 1 53.48000 4.037500 0.6467500 25.92600 41.04001
i 1 44.68000 4.180500 0.7832501 52.57600 -77.40000
i 1 44.10000 4.220000 0.7615000 53.99501 118.0800
i 1 55.42000 4.170000 0.7172500 16.33400 56.88001
i 1 50.38000 4.408500 0.7907501 33.26600 39.24001
i 1 54.30000 4.386000 0.3715000 20.06500 -37.44000
i 1 43.28000 4.467500 0.5012501 56.11100 148.6800
i 1 51.52000 4.001000 0.7495001 29.39900 -76.32001
i 1 52.84000 4.331000 0.8440000 26.25300 142.9200
i 1 45.06000 4.101500 0.9917500 52.58700 95.75998
i 1 50.68000 4.317000 0.2965000 34.66100 -162.3600
i 1 53.24000 4.252000 0.3430000 23.63300 10.08000
i 1 52.44000 4.437500 0.9595000 29.61300 -69.12001
i 1 47.22000 4.054000 0.8740000 45.67900 -122.0400
; i2 time dur  pan freq ampfolpos freqfolpos
i 2  4.00 54.0 0.5 5000 1.0       2.0
; i3 time dur  gain    pan warp resamp
i 3  28.0 10.0 10000.0 0.0 21.0 0.25
i 3  32.0 10.0 10000.0 1.0 19.0 0.28
i 3  36.0 10.0 10000.0 0.5 20.0 0.21
i 3  40.0 10.0 10000.0 1.0 14.0 0.24
i 3  44.0 10.0 10000.0 0.0 16.0 0.26
i 3  48.0 10.0 10000.0 0.5 12.0 0.22
</CsScore>
</CsoundSynthesizer>
