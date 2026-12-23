<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3701.csd: The Theme, Whispered
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      3                 ; LEVEL OF THE WHOLE PIECE
garev     init      0
gafiltr   init      0

          instr     1                 ; SOUNDIN
inrp      =         p4                ; P4: THE SOUNDIN FILE NUMBER
ibal      =         p5                ; P5: PANORAMA (FROM LEFT)
iamp      =         p6                ; P6: LEVEL OF GLOBAL LOUDNESS (VALUE BETWEEN 0 AND 1)
irev      =         p7                ; P7: ADD GLOBAL REVERB OR NOT: 1 YES, 0 NO
ifiltr    =         p8                ; P8: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
iba1      =         ibal*iamp
iba2      =         (1-ibal)*iamp
aout      soundin   p4
          if        ifiltr==0 goto cont1
gafiltr   =         aout
          goto      cont2
cont1:
          outch     1, gigain*(aout*iba1), 2, gigain*(aout*iba2)
cont2:
          if        irev==0 goto cont
garev     =         aout
cont:
          endin

          instr     99                ; GLOBAL REVERB
ifn       =         p4                ; P4: REVERB FUNCTION
ipogl     =         p5                ; P5: MAX REVERB
ifs       =         p6                ; P6: PANORAMA FUNCTION
istor     =         p7                ; P7: REVERB AMPLITUDE (ABOUT 1)
ibal      =         p8                ; P8: SOUND LOCALIZATION IN SPACE
igl       =         p9                ; P9: GLOBAL SIGNAL AMPLITUDE
ain       =         garev
krev      oscil     ipogl,1/p3,ifn
aout      reverb    ain,krev
          if         ifs<1 goto contin1
kspace    oscil     1,1/p3,ifs
          goto      contin2
contin1:
kspace    =         ifs
contin2:
iglo      =         igl*.5
          outch     1, gigain*(iglo*ibal*garev+istor*aout*kspace), 2, gigain*(iglo*(1-ibal)*garev+istor*aout*(1-kspace))
          endin
</CsInstruments>
<CsScore>
f100 0  256   7 5 256 8         ; LINE FROM 5 TO 8, NORMALIZED
f101 0  256   7 .6 100 .6 156 1 ; THE PLACE OF THE REVERB

; ins  strt   dur  file        pan  amp    rev  filt
i 1    1.55   0.5  "v6.flac"   0.6  0.2    1    0
i 1    1.75   0.5  "v17.flac"  0.6  0.02   1    0
i 1    2      0.5  "v11.flac"  0.6  0.06   1    0
i 1    4.65   0.5  "v6.flac"   0.6  0.2    1    0
i 1    4.85   0.5  "v17.flac"  0.6  0.015  1    0
i 1    5.06   0.5  "v11.flac"  0.6  0.06   1    0
i 1    5.25   0.5  "v6.flac"   0.6  0.1    1    0
i 1    5.47   0.5  "v36.flac"  0.6  0.05   1    0
i 1    5.7    0.5  "v6.flac"   0.6  0.2    1    0
i 1    5.89   0.5  "v17.flac"  0.6  0.035  1    0
i 1    6.3    0.5  "v11.flac"  0.6  0.08   1    0
i 1    6.52   0.5  "v6.flac"   0.6  0.2    1    0
i 1    6.76   0.5  "v36.flac"  0.6  0.08   1    0
i 1    6.98   0.5  "v6.flac"   0.6  0.2    1    0
i 1    7.2    0.5  "v17.flac"  0.6  0.02   1    0
i 1    7.4    0.5  "v11.flac"  0.6  0.065  1    0
i 1    7.64   0.5  "v6.flac"   0.6  0.15   1    0
i 1    7.82   0.5  "v36.flac"  0.6  0.062  1    0
i 1    8.04   0.5  "v6.flac"   0.6  0.35   1    0
i 1    8.24   0.5  "v17.flac"  0.6  0.06   1    0
i 1    8.49   0.5  "v11.flac"  0.6  0.08   1    0
i 1    5.15   0.5  "v17.flac"  0.2  0.015  0    0
i 1    5.35   0.5  "v6.flac"   0.2  0.04   0    0
i 1    5.56   0.5  "v22.flac"  0.2  0.005  0    0
i 1    5.75   0.5  "v17.flac"  0.2  0.017  0    0
i 1    5.97   0.5  "v32.flac"  0.2  0.015  0    0
i 1    6.2    0.5  "v17.flac"  0.2  0.02   0    0
i 1    6.39   0.5  "v6.flac"   0.2  0.06   0    0
i 1    6.8    0.5  "v22.flac"  0.2  0.015  0    0
i 1    7.02   0.5  "v17.flac"  0.2  0.025  0    0
i 1    7.26   0.5  "v32.flac"  0.2  0.02   0    0
i 1    7.48   0.5  "v17.flac"  0.2  0.03   0    0
i 1    7.7    0.5  "v6.flac"   0.2  0.085  0    0
i 1    7.9    0.5  "v22.flac"  0.2  0.025  0    0
i 1    8.14   0.5  "v17.flac"  0.2  0.035  0    0
i 1    8.32   0.5  "v32.flac"  0.2  0.025  0    0
i 1    8.54   0.5  "v17.flac"  0.2  0.04   0    0
i 1    8.74   0.5  "v6.flac"   0.2  0.1    0    0
i 1    8.99   0.5  "v22.flac"  0.2  0.03   0    0
i 1    5.65   0.5  "v11.flac"  1    0.005  0    0
i 1    5.85   0.5  "v17.flac"  1    0.01   0    0
i 1    6.06   0.5  "v6.flac"   1    0.07   0    0
i 1    6.25   0.5  "v11.flac"  1    0.005  0    0
i 1    6.47   0.5  "v42.flac"  1    0.02   0    0
i 1    6.7    0.5  "v11.flac"  1    0.005  0    0
i 1    6.89   0.5  "v17.flac"  1    0.01   0    0
i 1    7.3    0.5  "v6.flac"   1    0.07   0    0
i 1    8.52   0.5  "v11.flac"  1    0.005  0    0
i 1    8.76   0.5  "v42.flac"  1    0.02   0    0
i 1    8.98   0.5  "v11.flac"  1    0.005  0    0
i 1    9.2    0.5  "v17.flac"  1    0.01   0    0
i 1    9.4    0.5  "v6.flac"   1    0.07   0    0
i 1    9.64   0.5  "v11.flac"  1    0.005  0    0
i 1    9.82   0.5  "v42.flac"  1    0.009  0    0
i 1    10.04  0.5  "v11.flac"  1    0.004  0    0
i 1    10.24  0.5  "v17.flac"  1    0.003  0    0
i 1    10.49  0.5  "v6.flac"   1    0.006  0    0
; ins  strt  dur  rvtfn  rvt  pan  amp    drypan  dryamp
i 99   1     14   100    8    101  0.002  0.6     0.001
</CsScore>
</CsoundSynthesizer>
