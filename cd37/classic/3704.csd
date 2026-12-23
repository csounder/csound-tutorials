<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3704.csd: Echoes That Become a Melody
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      1.7               ; LEVEL OF THE WHOLE PIECE
          instr     9                 ; ECHOES, FILTERED TO TWO PITCHES
inrp      =         p4                ; P4: SOUND FILE FUNCTION NUMBER
iamp      =         p5                ; P5: GLOBAL AMPLITUDE
iamax     =         p6                ; P6: MAX FREQUENCY
iff       =         p7                ; P7: FREQUENCY CHANGE FUNCTION
ifreqf    =         p8                ; P8: MID FREQUENCY OF FILTER
iwart     =         p9                ; P9: FILTER BAND WIDTH AT THE END
iobd      =         p10               ; P10: ECHO FREQUENCY
interw    =         p11               ; P11: PITCH GAP
itime     =         p12               ; P12: TIME OF FILTRATION
irtime    =         p13               ; P13: REVERB TIME FUNCTION
irf       =         p14               ; P14: MAX REVERB
ifiltr    =         p15               ; P15: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
iamp      =         p16               ; P16: REVERB AMPLITUDE
iampp     =         p17               ; P17: FACTOR OF OUTPUT SIGNAL AMPLITUDE
ifi       =         ifreqf*interw
iap       =         iamp*.5
iapp      =         iampp*.5
kfreq     oscil     iamax,1/p3,iff
ain       loscil    iamp,kfreq,inrp,200
acomb     comb      ain,.5*p3,iobd
kpasm     expseg    15000,p3-itime,iwart,itime,iwart
afiltr1   reson     .5*acomb,ifreqf,kpasm
afiltr2   reson     .5*acomb,ifi,kpasm
afiltr    =         afiltr1+afiltr2
          if        irtime==0 goto contin1
krtime    oscil     irf,1/p3,irtime
aout      reverb    afiltr,krtime
          goto      contin2
contin1:
aout      =         afiltr
contin2:
          if        ifiltr==0 goto cont1
gafiltr   =         aout*iap+afiltr*iapp
          goto      cont2
cont1:
asign     =         aout*iap+afiltr*iapp
          outch     1, gigain*(asign), 2, gigain*(asign)
cont2:
          endin
</CsInstruments>
<CsScore>
f48  0  131072 1 "v48.flac" 0 0 0 ; THE LETTER D
f59  0  131072 1 "v59.flac" 0 0 0 ; THE LETTER N
f61  0  131072 1 "v61.flac" 0 0 0 ; THE LETTER R
f62  0  131072 1 "v62.flac" 0 0 0 ; THE LETTER S
f65  0  131072 1 "v65.flac" 0 0 0 ; THE LETTER T
f102 0  256   7 1 256 1          ; ALWAYS 1

; ins  strt   dur  sound  x     freq  ffn  filter  band  echo  ratio  t    revfn  rvt  filt  rvamp  amp
i 9    0      5    65     0.9   200   102  200     200   0.4   1      0    102    0.1  0     0.16   1.12
i 9    0.2    5    65     0.9   200   102  200     200   0.38  1      0    102    0.1  0     0.16   0.96
i 9    1.7    5    65     1     200   102  200     200   0.36  1      0    102    0.1  0     0.16   1.28
i 9    1.88   5    65     1     200   102  200     200   0.34  1      0    102    0.1  0     0.16   1.12
i 9    2.5    5    62     0.9   200   102  200     200   0.4   1      0    102    0.1  0     0.16   1.04
i 9    2.7    5    62     0.9   200   102  200     200   0.42  1      0    102    0.1  0     0.16   0.96
i 9    5.7    5    65     0.8   200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.64
i 9    6.7    5    59     0.7   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.48
i 9    7.7    5    65     0.2   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.64
i 9    9.7    5    65     0.6   200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   0.8
i 9    11.6   5    65     0.7   200   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   1.28
i 9    13.5   5    65     0.85  200   102  200     200   0.17  1.33   0.3  102    0.1  0     0.16   2.08
i 9    15.4   4    65     1     220   102  200     200   0.16  1.33   0.3  102    0.1  0     0.16   2.88
i 9    8.7    5    62     0.3   200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.8
i 9    10.6   5    62     0.65  200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   1.44
i 9    12.5   5    62     0.85  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   2.08
i 9    14.4   4    62     1     214   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   2.72
i 9    10.2   5    59     0.41  200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.8
i 9    12.1   5    59     0.72  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   1.44
i 9    14     4    59     1     215   102  200     200   0.17  1.33   0.3  102    0.1  0     0.16   2.4
i 9    11.2   5    48     0.45  200   102  200     200   0.22  1.33   0.3  102    0.1  0     0.16   0.96
i 9    13.1   5    48     0.8   200   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   1.44
i 9    15     4    48     1     209   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   2.4
i 9    12.45  5    61     0.23  200   102  200     200   0.23  1.33   0.3  102    0.1  0     0.16   0.16
i 9    12.9   5    61     0.45  200   102  200     200   0.21  1.33   0.3  102    0.1  0     0.16   0.32
i 9    13.35  5    61     0.53  213   102  200     200   0.2   1.33   0.3  102    0.1  0     0.16   0.48
i 9    13.8   5    61     0.55  200   102  200     200   0.19  1.33   0.3  102    0.1  0     0.16   0.64
i 9    14.25  5    61     0.57  200   102  200     200   0.18  1.33   0.3  102    0.1  0     0.16   0.8
i 9    14.75  4    61     0.6   218   102  200     200   0.16  1.33   0.3  102    0.1  0     0.16   0.96
</CsScore>
</CsoundSynthesizer>
