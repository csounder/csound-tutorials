<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2801.csd: Macchu Picchu, Introduction
; Riccardo Bianchini. From The Csound Book, CD-ROM chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga2       init      0
ga4       init      0

          instr     2                 ; BAND-PASSED NOISE
ifrq      =         cpspch(p5)        ; PITCH TO CPS
iamp      =         ampdb(p4-90)      ; DB TO AMPLITUDE
itim      =         p3/3
; STEREO
          if        p6>=0 goto stereo ; STEREO POSITION ASSIGNED OR
; RANDOM?
ipan      random    0, 1              ; A RANDOM POSITION
kst       =         ipan
          kgoto     donest
stereo:
kst       =         p6                ; STEREO ASSIGNED, KST=P6
donest:
; AMPLITUDE ENVELOPE
k1        linseg    0,itim,iamp,itim,iamp,itim-.01,0.,.01,0
; RANDOM (WHITE NOISE) GENERATION
a1        rand      1,.4
; BAND PASS FILTERING OF RANDOM: CENTER FREQUENCY = IFRQ,
; BANDWIDTH = P4, RESCALING =2
aout      reson     a1*k1,ifrq,p7,2
ga2       =         ga2+aout
          outch     1, aout*(1-kst)*2, 2, aout*kst*2
          endin

          instr     4                 ; BAND-PASS FILTERED PULSE
ifrq      =         cpspch(p5)        ; PITCH TO CPS
iamp      =         ampdb(p4-90)      ; DB TO AMPLITUDE
          if        p6>=0 goto stereo ; STEREO ASSIGNMENT
; (SEE INSTR 2)
ipan      random    0, 1              ; A RANDOM POSITION
kst       =         ipan
          kgoto     donest
stereo:
kst       =         p6
donest:
; LETS GENERATE A PULSE (NOT REALLY A PULSE, SINCE
; RISE TIME ITS .01 SEC)
a1        linseg    0,1/kr,p4/32768,1/kr,0,p3-.2/kr,0
; BAND PASS FILTERING
aout      reson     a1,ifrq,ifrq/12   ; BAND PASS FILTER, BANDWIDTH
; IS ALWAYS A 1/12D OF CENTER
; FREQUENCY
ga4       =         aout              ; COPY AOUT TO GA4
; (FOR REVERB)
          outch     1, aout*(1-kst), 2, aout*kst
          endin

          instr     7                 ; PAN FLUTE
ioct      =         octpch(p5)
iamp      =         ampdb(p4-90)
kenv1     linseg    0,.02,iamp,.02,iamp*.7,p3-.08,iamp*.3,.03,0,.01,0
kenv2     linseg    0,.02,iamp*.2,p3-.02,0,.01,0
kvibr     randi     .01,6,-1
kfrq      =         cpsoct(ioct+kvibr)
a1        oscili    kenv1,kfrq,7      ; GENERATE A TONE
; BASED ON FN 7 (1ST AND 2ND HARMONICS)
a2        rand      kenv2
a3        reson     a2,kfrq*2,kfrq/48,2 ; ADD A BIT OF RANDOM
; NOISE BAND-PASS FILTERED AT 2 TIMES THE PITCH
; OF OSCILLATOR, BANDWIDTH 1/48TH OF CENTER
; FREQUENCY
ga4       =         (a1+a3)/2
          outch     1, ga4*(1-p6)*2, 2, ga4*p6*2
          endin

          instr     17                ; REVERB FOR THE PAN FLUTE
a0        tone      ga4,sr/4
a1        reverb    a0/2,3
          outch     1, a1, 2, a1
          endin

          instr     10                ; REVERB, WITH COMB AND ALLPASS
gax       atone     ga2+ga4,20
a1        comb      gax,p4,.011
a2        comb      gax,p4,.02
a3        comb      gax,p4,.037
a4        comb      gax,p4,.051
a5        =         (a1+a2+a3+a4)/4
a6        alpass    a5,p4,.76
a7        alpass    a6,p4,.37
ax        =         (a2+a3+a1+a2+a3+a4)/6
          outch     1, ax, 2, ax
ga2       =         0
ga4       =         0
          endin
</CsInstruments>
<CsScore>
f7   0  4096  10 1 .5 ; FIRST AND SECOND HARMONICS

; ins  strt  dur  dB  pch   pan  bandw
i 2    0     7    45  8.00  1    10
i 2    3.5   6    45  7.10  0    10
i 2    6     5    45  8.07  0.8  10
i 2    8.5   5    45  8.02  0.2  10
i 2    10    6    45  9.01  0.6  10
i 2    12.5  8    45  9.08  0.4  10
i 2    15    7    45  9.01  0.4  10
i 2    19.5  7    45  9.01  0.6  10
i 2    20    6    45  8.03  0.7  10
i 2    25    8    45  8.05  0.7  10
i 2    25    6    45  8.06  0.7  10
i 2    30    8    45  8.03  0.5  10
i 2    32    9    45  7.11  0.7  10
i 2    37    9    45  8.00  0.7  10
i 2    40    8    45  7.06  0.7  10
i 2    45    9    45  7.02  0.7  10
i 2    45    8    45  7.09  0.7  10
i 2    50    9    45  7.05  0.7  10
; ins  strt   dur   dB  pch     pan
i 4    5      0.29  74  10.084  -1
i 4    6      0.29  74  9.014   -1
i 4    6.5    0.29  74  10.04   -1
i 4    7.2    0.29  74  11.00   -1
i 4    8.1    0.29  60  8.08    -1
i 4    9      0.29  74  10.054  -1
i 4    9.29   0.29  74  10.00   -1
i 4    9.58   0.29  74  10.014  -1
i 4    12     0.29  54  10.054  -1
i 4    12.29  0.27  52  9.109   -1
i 4    12.56  0.2   50  9.089   -1
i 4    12.76  0.21  49  9.088   -1
i 4    12.97  0.2   48  9.062   -1
i 4    13.17  0.18  46  9.06    -1
i 4    13.35  0.17  45  9.058   -1
i 4    13.52  0.14  44  9.093   -1
i 4    13.66  0.14  43  9.076   -1
i 4    13.8   0.15  42  9.022   -1
i 4    13.95  0.13  41  9.037   -1
i 4    14.08  0.12  40  9.035   -1
i 4    14.2   0.11  39  9.029   -1
i 4    14.31  0.11  39  9.022   -1
i 4    14.42  0.1   38  8.112   -1
i 4    14.52  0.1   37  9.02    -1
i 4    14.62  0.09  37  8.084   -1
i 4    14.71  0.08  36  8.091   -1
i 4    14.79  0.07  35  8.096   -1
i 4    14.86  0.09  35  8.089   -1
i 4    14.95  0.07  34  8.066   -1
i 4    20     0.27  54  10.03   -1
i 4    20.27  0.25  52  10.023  -1
i 4    20.52  0.23  51  9.091   -1
i 4    20.75  0.22  49  9.001   -1
i 4    20.97  0.2   48  9.067   -1
i 4    21.17  0.18  46  9.082   -1
i 4    21.35  0.15  45  9.072   -1
i 4    21.5   0.17  44  9.058   -1
i 4    21.67  0.15  43  9.071   -1
i 4    21.82  0.14  42  9.062   -1
i 4    21.96  0.13  41  9.039   -1
i 4    22.09  0.12  40  9.005   -1
i 4    22.21  0.11  39  8.118   -1
i 4    22.32  0.11  39  8.114   -1
i 4    22.43  0.1   38  8.098   -1
i 4    22.53  0.1   37  9.025   -1
i 4    22.63  0.09  36  8.104   -1
i 4    22.72  0.09  36  9.017   -1
i 4    22.81  0.09  35  8.083   -1
i 4    22.9   0.06  35  8.106   -1
i 4    22.96  0.06  34  8.095   -1
i 4    23.02  0.09  36  8.095   -1
i 4    23.11  0.12  32  8.095   -1
i 4    23.23  0.16  42  8.095   -1
i 4    23.39  0.22  46  8.095   -1
i 4    23.61  0.32  50  8.095   -1
i 4    23.93  0.42  47  8.095   -1
i 4    24.35  0.52  44  8.095   -1
i 4    24.87  0.62  40  8.095   -1
i 4    26     0.5   64  9.00    -1
i 4    27     0.5   69  9.076   -1
i 4    28.56  0.5   72  10.02   -1
i 4    30     0.5   30  8.00    -1
; ins  strt   dur   dB  pch    pan
i 7    35     0.2   70  10.07  0
i 7    35.2   3     60  10.04  0
i 7    38.2   3     60  9.10   0
i 7    41.2   0.15  70  10.07  1
i 7    41.35  0.15  70  10.04  1
i 7    41.5   0.15  70  10.07  1
i 7    41.65  4     60  10.04  1
i 7    47     0.15  60  9.10   0.5
i 7    47.15  0.13  60  10.00  0.5
i 7    47.28  0.11  60  10.02  0.5
i 7    47.39  0.1   60  10.04  0.5
i 7    47.49  3     60  10.06  0.5
i 7    51     0.2   50  10.06  0
i 7    51.2   0.17  55  10.06  0
i 7    51.37  0.14  60  10.06  0
i 7    51.51  0.12  65  10.06  0
i 7    51.63  0.1   70  10.06  0
i 7    51.73  0.09  73  10.06  0
i 7    51.82  2     55  10.06  0
i 7    55     0.2   70  10.07  1
i 7    55.2   3     60  10.04  1
i 7    57     0.2   60  9.10   0
i 7    57.2   3     55  10.00  0
i 7    59     0.4   70  10.07  1
i 7    59.4   0.4   60  10.04  1
i 7    59.8   0.5   65  9.10   1
i 7    60.3   3     65  10.00  1
i 7    63     0.2   60  10.04  0
i 7    64     0.2   56  10.04  0
i 7    65.5   0.2   53  10.04  0
i 7    68     0.2   50  10.04  0
i 7    69     0.2   50  10.04  0
; ins  strt  dur  revtime
i 10   0     33   3
; ins  strt  dur
i 17   35    40
</CsScore>
</CsoundSynthesizer>
