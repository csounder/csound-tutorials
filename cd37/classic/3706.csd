<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3706.csd: A Gong, Read in All Directions
; Magdalena Klapper. From The Csound Book, CD-ROM chapter 37. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gigain    init      2.4               ; LEVEL OF THE WHOLE PIECE
          instr     4                 ; THE TABLE IS READ WITH A MOVING INDEX
idl       =         p4                ; P4: SOUND FILE LENGTH ( IN SEK.)
iroz1     =         p5                ; P5: INDEX SPECIFICATION FUNCTION LENGTH
inr1      =         p6                ; P6: INDEX SPECIFICATION FUNCTION NUMBER
iroz2     =         p7                ; P7: SOUND FILE FUNCTION LENGTH
inr2      =         p8                ; P8: SOUND FILE FUNCTION NUMBER
ifamp     =         p9                ; P9: AMPLITUDE FUNCTION (FROM 1 TO 0)
iamp      =         p10               ; P10: VALUE OF MAX AMPLITUDE (ABOUT 1)
ibal      =         p11               ; P11: PANORAMA
irev      =         p12               ; P12: ADD GLOBAL REVERB OR NOT: 1 YES, 0 NO
ifiltr    =         p13               ; P13: ADD GLOBAL FILTER OR NOT: 1 YES, 0 NO
aind1     phasor    1/idl
aind2     tablei    aind1*iroz1,inr1  ; READING INDEX
aout      table     aind2*iroz2,inr2  ; READING SOUND
          if        ifamp<=1 goto contin1
kamp      oscil     iamp,1/idl,ifamp  ; AMPLITUDE
          goto      contin2
contin1:
kamp      =         ifamp
contin2:
          if        ifiltr==0 goto cont1
gafiltr   =         aout
          goto      cont2
cont1:
kba1      =         ibal*kamp
kba2      =         (1-ibal)*kamp
          outch     1, gigain*(aout*kba1), 2, gigain*(aout*kba2)
cont2:
          if        irev==0 goto cont
garev     =         aout
cont:
          endin
</CsInstruments>
<CsScore>
f81  0  524288 1 "v81.flac" 0 0 0                   ; GONG
f83  0  524288 1 "v83.flac" 0 0 0                   ; HIGH GONG
f200 0  512   -7 1 205 .15 51 .75 51 .15 205 1      ; THE INDEX OF FIGURE 2
f201 0  512   -7 0 100 .5 60 .1 120 .8 60 .35 172 1 ; ANOTHER PATH THROUGH THE SOUND

; FIGURE 2, IN 12 SECONDS
; ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    0     12   12   512    200    316197  81     0.9    0    0.5  0    0

; TWO LEVELS: A LOW GONG, SLOW
; ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    13    45   45   512    200    316197  81     0.9    0    0.3  0    0

; ... AND A HIGH ONE, FASTER
; ins  strt  dur  len  ixlen  index  sndlen  sound  ampfn  amp  pan  rev  filt
i 4    15    22   11   512    201    270554  83     0.5    0    0.8  0    0
i 4    38    19   19   512    200    270554  83     0.5    0    0.8  0    0
</CsScore>
</CsoundSynthesizer>
