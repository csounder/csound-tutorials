<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3702.csd: A Cluster of Gongs
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      0.48              ; LEVEL OF THE WHOLE PIECE
garev     init      0
gafiltr   init      0

          instr     2                 ; LOSCIL
inrf      =         p4                ; P4: THE SOUND FILE FUNCTION NUMBER
iampl     =         p5                ; P5: CONSTANT AMPLITUDE (VALUE BETWEEN 0 AND 1)
ibal      =         p6                ; P6: PANORAMA (FROM LEFT)
iamp      =         p7                ; P7: MAX FREQUENCY IN RELATION TO VALUE 200
iff       =         p8                ; P8: PITCH CHANGE FUNCTION
irev      =         p9                ; P9: ADD GLOBAL REVERB OR NOT: 1 YES, 0 NO
ifiltr    =         p10               ; P10: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
kfreq     oscil     iamp,1/p3,iff
          if        ibal<=1 goto contin ; LOCALIZATION OF SOUND CHANGING IN TIME OR NOT
kbal      oscil     1,1/p3,ibal
          goto      contin2
contin:
kbal      =         ibal
contin2:
aout      loscil    iampl, kfreq, inrf, 200
          if        irev==0 goto cont1
garev     =         aout
cont1:
          if        ifiltr==0 goto cont2
gafiltr   =         aout
          goto      cont3
cont2:
          outch     1, gigain*(kbal*aout), 2, gigain*((1-kbal)*aout)
cont3:
          endin
</CsInstruments>
<CsScore>
f81  0  524288 1 "v81.flac" 0 0 0 ; GONG
f82  0  524288 1 "v82.flac" 0 0 0 ; THE SAME GONG, REVERSED
f102 0  256   7 1 256 1          ; ALWAYS 1

; ins  strt  dur  sound  amp   pan  freq    ffn  rev  filt
i 2    9.95  10   82     0.75  0.9  200     102  0    0
i 2    16.5  10   81     0.75  0.1  200     102  0    0
i 2    7.92  10   82     0.75  0.8  156.25  102  0    0
i 2    16.4  10   81     0.75  0.2  156.25  102  0    0
i 2    5.8   15   82     0.75  0.7  125     102  0    0
i 2    16.3  15   81     0.75  0.3  125     102  0    0
i 2    3.12  15   82     0.75  0.6  100     102  0    0
i 2    16.2  15   81     0.75  0.4  100     102  0    0
i 2    0     20   82     0.75  0.5  80      102  0    0
i 2    16.1  20   81     0.75  0.5  80      102  0    0
</CsScore>
</CsoundSynthesizer>
