<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3705.csd: Tremolo and Glissando
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      1.9               ; LEVEL OF THE WHOLE PIECE
          instr     5                 ; AMPLITUDE FROM A FUNCTION THAT REPEATS
ifamp     =         p4                ; P4: AMPLITUDE FUNCTION (SHAPE OF ONE CYCLE-MAY BE REPEATED WITH FREQUENCY CHANGING IN TIME)
inf       =         p5                ; P5: SOUND FILE FUNCTION NUMBER
ibal      =         p6                ; P6: PANORAMA
iampl     =         p7                ; P7: AMPLITUDE (FROM 1 TO 0)
ifster    =         p8                ; P8: AMPLITUDE MODIFICATION FUNCTION NUMBER
iffamp    =         p9                ; P9: MAX AMPLITUDE OF FREQUENCY CHANGING
iamp      =         p10               ; P10: MAX FREQUENCY IN RELATION TO 200
iff       =         p11               ; P11: FREQUENCY CHANGE FUNCTION
istor     =         p12               ; P12: PITCH COEFFICIENT
irev      =         p13               ; P13: ADD GLOBAL REVERB OR NOT: 1 YES, 0 NO
ifiltr    =         p14               ; P14: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
kfre      oscil     iffamp,1/p3,ifster
kfamp     oscil     1,kfre,ifamp
kfreq     oscil     iamp,1/p3,iff
kampl     =         kfamp*iampl       ; AMPLITUDE MODIFICATION
kfrequ    =         kfreq+istor       ; FREQUENCY CHANGE
aout      loscil    kampl,kfrequ,inf,200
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
f4   0  262144 1 "v4.flac" 0 0 0                      ; THE LETTER A
f28  0  524288 1 "v28.flac" 0 0 0                     ; THE LETTER O
f38  0  524288 1 "v38.flac" 0 0 0                     ; THE LETTER Y
f102 0  256   7 1 256 1                               ; ALWAYS 1
f105 0  256   7 1 256 0                               ; LINE DOWN
f106 0  256   -7 .5 32 .75 64 .25 64 .75 64 .25 32 .5 ; MOVES LEFT AND RIGHT
f118 0  256   5 1 256 .1                              ; EXPONENTIAL DECAY
f119 0  256   7 0 128 1 128 0                         ; TRIANGLE
f120 0  256   7 0 256 1                               ; LINE UP
f128 0  256   7 1 100 1 156 .8                        ; 1, THEN DOWN TO .8

; A, FASTER AND FASTER
; ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    0     5    119    4      0.5  0.7  120     14    200   102  0    0    0

; Y, SLOWER AND SLOWER, SHARP ATTACKS
; ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    5.5   6.7  118    38     0.3  0.7  105     12    200   128  0    0    0

; O, FALLING
; ins  strt  dur  ampfn  sound  pan  amp  ratefn  rate  freq  ffn  add  rev  filt
i 5    12.7  8    119    28     0.7  0.7  106     20    260   105  40   0    0
</CsScore>
</CsoundSynthesizer>
