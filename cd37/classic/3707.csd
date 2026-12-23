<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3707.csd: A Voice from 45 Sine Waves
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      1.8               ; LEVEL OF THE WHOLE PIECE
          instr     10                ; ADSYN
itime     =         p4                ; P4: MAX AMPLITUDE
iftime    =         p5                ; P5: AMPLITUDE FUNCTION
ifmod     =         p6                ; P6: MAX FREQUENCY
iffmod    =         p7                ; P7: FREQUENCY FUNCTION
ispeed    =         p8                ; P8: MAX TIME
ifspeed   =         p9                ; P9: TIME FUNCTION
ibal      =         p10               ; P10: PANORAMA
irev      =         p14               ; P14: ADD GLOBAL REVERB OR NOT: 1 YES, 0 NO
ifiltr    =         p15               ; P15: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
ktime     oscil     itime,1/p3,iftime
kfmod     oscil     ifmod,1/p12,iffmod
kspeed    oscil     ispeed,1/p3,ifspeed
aout      adsyn     ktime,p13+kfmod,kspeed, p11
          if        ifiltr==0 goto cont1
gafiltr   =         aout
          goto      cont2
cont1:
          outch     1, gigain*(aout*ibal), 2, gigain*(aout*(1-ibal))
cont2:
          if        irev==0 goto cont
garev     =         aout
cont:
          endin
</CsInstruments>
<CsScore>
f102 0  256   7 1 256 1                ; ALWAYS 1
f114 0  256   10 1                     ; SINE
f127 0  256   7 0 32 1 128 1 64 1 32 0 ; FADE IN AND OUT

; THE LETTER A, AS IT WAS ANALYZED
; ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   0     2.5  0.8   127    0.006  114    1      102   0.5   "h4.het"   0.7     1      0    0

; A FIFTH HIGHER, BUT NOT SHORTER
; ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   3     2.5  0.8   127    0.006  114    1      102   0.5   "h4.het"   0.7     1.5    0    0

; SLOWER, BUT NOT LOWER
; ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   6     7    0.8   127    0.006  114    0.35   102   0.5   "h4.het"   0.7     1      0    0

; THE LETTER S: NOISE BECOMES A TONE
; ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   13.5  0.5  1     102    0      114    0.4    102   0.5   "h62.het"  0.7     1      0    0
i 10   14.5  2    1     102    0      114    0.1    102   0.5   "h62.het"  0.7     0.75   0    0

; A CLUSTER: MAJOR TRIADS OF A AND U
; ins  strt  dur  amp   ampfn  vib    vibfn  speed  spfn  pan   file       vibdur  freq   rev  filt
i 10   18    9    0.33  127    0.008  114    0.28   102   0.5   "h4.het"   0.8     0.5    0    0
i 10   18.5  8.5  0.33  127    0.008  114    0.12   102   0.2   "h34.het"  0.93    0.625  0    0
i 10   19    8    0.33  127    0.008  114    0.3    102   0.8   "h4.het"   1.06    0.75   0    0
i 10   19.5  7.5  0.33  127    0.008  114    0.13   102   0.35  "h34.het"  1.19    1      0    0
i 10   20    7    0.33  127    0.008  114    0.31   102   0.65  "h4.het"   1.32    1.25   0    0
i 10   20.5  6.5  0.33  127    0.008  114    0.14   102   0.1   "h34.het"  1.45    1.5    0    0
i 10   21    6    0.33  127    0.008  114    0.33   102   0.9   "h4.het"   1.58    2      0    0
</CsScore>
</CsoundSynthesizer>
