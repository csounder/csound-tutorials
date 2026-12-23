<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; highway70.csd: Highway 70, Part 5
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         256
nchnls    =         2
0dbfs     =         1

gaverbl        init      0                     ; INITIALIZE THE REVERB GLOBALS
gaverbr        init      0
gipref         init      15.238173             ; PITCH REF = B 1ST OCTAVE (A=440)
gitempo        init      212.001               ; FOR BEAT TO SECOND CONVERSION
gklevell       init      1.5                   ; GLOBAL LEVEL CONTROLS
gklevelr       init      1.5

               instr     1                     ; SETS NEW GLOBAL PITCH REF TO P4
; MUST BE NUMBERED 1 TO BE CALLED FIRST
gipref         =         p4
               endin

               instr     3                     ; INSTRUMENT TO PLAY BACK GLOCK SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct           pow       2, (p7-2)
iorigpch       =         3520                  ; ORIGINAL FREQ OF THE GLOCK SAMPLE
imaxamp        =         0.004                 ; OVERALL AMP FACTOR
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         0.5                   ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease

kenv           linseg    0, 0.05, p4, p3-0.05, 0
aorig          diskin    "glocka5.aif", ifreq/iorigpch, 0
kfiltenv       line      ifreq*p13, p3, ifreq/5 ; LP FILTER ENVELOPE
afilt          tone      aorig, kfiltenv
asig           balance   afilt, aorig          ; NORMALIZE AMPLITUDE
asig           =         asig*imaxamp*kenv
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.5
gaverbr        =         gaverbr+asigr*0.5
               endin

               instr     4
; P4       =    LOUDNESS
; P5-7     =    START PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    ATTACK
; P14      =    DECAY
ioct           pow       2, (p7-2)
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 RANGE
imaxamp        =         0.004                 ; OVERALL AMP FACTOR
iattack        =         0.001+p13*60/gitempo  ; CONVERT TO SECONDS
idecay         =         0.001+p14*60/gitempo  ; CONVERT TO SECONDS
igtrfreq       =         750                   ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ivcfreq        =         750                   ; ORIGINAL FREQ OF THE CONVOLVED SAMPLE
idepth         =         1                     ; MAX DEPTH OF DELAYS IN SECONDS
idelay1        linrand   idepth                ; RANDOM DELAY TIMES UP TO IDEPTH
idelay2        linrand   idepth
idelay3        linrand   idepth
irelease       =         0.2                   ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease
; TRIANGULAR LOUDNESS ENVELOPE
kenv           linseg    0, iattack, p4, p3-iattack-idecay, p4, idecay, 0
agtr           diskin    "warpgtrf.aif", ifreq/igtrfreq ; TIME-SHIFTED GTR SAMPLE
avc            diskin    "gtrvcfs4.aif", ifreq/ivcfreq ; GTR CONVOLVED W/VOICE
agtr           tone      agtr, ifreq           ; LP FILTER GUITAR
ares           =         avc*2+agtr            ; mix them (with more voice)
a0             delayr    idepth                ; TRIPLE-TAP DELAY LINE AT RANDOM TIMES
a1             deltapi   idelay1
a2             deltapi   idelay2
a3             deltapi   idelay3
               delayw    ares
asig           =         ares+a1+a2+a3
asig           balance   asig, agtr            ; NORMALIZE AMPLITUDE
asig           =         asig*kenv*imaxamp
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.2
gaverbr        =         gaverbr+asigr*0.2
               endin

               instr     6                     ; PLAYS A MIX OF TIME-SHIFTED GUITAR AND GLOCK
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct           pow       2, (p7-3)
ivcpch         =         750                   ; ORIGINAL FREQ OF THE GUITAR SAMPLE
iglockpch      =         1760                  ; ORIGINAL FREQ OF THE GLOCK SAMPLE
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 SCALE
imaxamp        =         0.005                 ; OVERALL AMP FACTOR
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         0.08                  ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease           ;

kenv           linseg    0, 0.03, p4, p3-0.03, 0
agtr           diskin    "warpgtrf.aif", ifreq/ivcpch, 0 ; SUSTAINED GTR TIMBRE
agtr           butterlp  agtr, ifreq*p13       ; LP FILTER IT, P13 IS BRIGHTNESS
aglock         diskin    "glocka5.aif", ifreq/iglockpch, 0
asig           =         aglock+agtr           ; MIX THE TWO
asig           balance   asig, aglock          ; NORMALIZE AMPLITUDE
asig           =         asig*kenv*imaxamp
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.2
gaverbr        =         gaverbr+asigr*0.2
               endin

               instr     7                     ; INSTRUMENT TO PLAY DISTORTED GUITAR SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct           pow       2, (p7-3)
iorigpch       =         113                   ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 SCALE
imaxamp        =         0.0025                ; OVERALL AMP FACTOR
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         0.08                  ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease           ;

kenv           linseg    0, 0.03, p4, p3-irelease-0.01, p4, irelease, 0
kfiltenv       line      ifreq*p13, p3, ifreq/5 ; LP FILTER ENVELOPE
asamp          diskin    "disgtra4.aif", ifreq/iorigpch, 0
acomb          comb      asamp, 99, 1/ifreq    ; FILTER OUT EVERYTHING BUT HARMONICS
aorig          diskin    "disgtra4.aif", iorigpch, 0
anoise         comb      aorig, 99, 1.4142/iorigpch ; FILTER OUT HARMONICS
asig           =         anoise+acomb          ; MIX THE NOISY ATTACK W/ HARMONICS
asig           butterlp  asig, ifreq*p13       ; AND LP THE RESULT, P13 IS BRIGHTNESS
asig           balance   asig, asamp           ; NORMALIZE AMPLITUDE
asig           =         asig*imaxamp*kenv
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.2
gaverbr        =         gaverbr+asigr*0.2
               endin

               instr     8                     ; INSTRUMENT TO PLAY DISTORTED GUITAR SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
; P12           NOT USED
; P13      =    BRIGHTNESS
ioct           pow       2, (p7-2)
iorigpch       =         113                   ; ORIGINAL FREQ OF THE GUITAR SAMPLE
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 SCALE
imaxamp        =         0.0032                ; OVERALL AMP FACTOR
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         0.08                  ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease

kenv           linseg    0, 0.06, p4, p3-irelease-0.01, p4, irelease, 0
kfiltenv       line      ifreq*p13, p3, ifreq/5 ; LP FILTER ENVELOPE
asamp          diskin    "disgtra4.aif", ifreq/iorigpch, 0
asig           comb      asamp, 99, 1/ifreq    ; FILTER OUT EVERYTHING BUT HARMONICS
asig           butterlp  asig, ifreq*p13       ; LP FILTER THE REST, P13 IS BRIGHTNESS
asig           balance   asig, asamp           ; NORMALIZE AMPLITUDE
asig           =         asig*imaxamp*kenv
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.2
gaverbr        =         gaverbr+asigr*0.2
               endin

               instr     9                     ; INSTRUMENT TO PLAY AND DISTORT ELECTRIC BASS SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    START PAN
; P12      =    END PAN
; P13      =    BRIGHTNESS
ioct           pow       2, (p7-2)
iorigpch       =         113                   ; ORIGINAL FREQ OF THE GUITAR SAMPLE
imaxamp        =         0.006                 ; OVERALL AMP FACTOR
istartpan      =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 SCALE
iendpan        =         (p12+1)/2             ; PAN AT END OF NOTE
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         0.05                  ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease           ;

kpan           linseg    istartpan, p3, iendpan
kenv           linseg    0, 0.05, p4, p3-irelease-0.05, p4, irelease, 0
asig           diskin    "bassa3.aif", ifreq/iorigpch, 0
asamp          tablei    (asig+1)/2, 1, 1      ; NON-LINEAR DISTORTION LOOKUP
kfiltenv       linseg    ifreq*p13, 0.5, ifreq*p13/8, 0.5, ifreq*p13, p3-1, ifreq*p13
ares           butterlp  asamp, kfiltenv       ; LP FILTER SWEEP (ON LONG NOTES)
ares           butterhp  ares, ifreq/2         ; FILTER OUT ANY RUMBLE
aorig          balance   ares, asamp           ; NORMALIZE AMPLITUDE
asig           =         asig*imaxamp*kenv
asigl          =         asig*kpan*gklevell
asigr          =         asig*(1-kpan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl*0.5
gaverbr        =         gaverbr+asigr*0.5
               endin

               instr     10                    ; INSTRUMENT TO PLAY GLOCK SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-12         NOT USED
; P13      =    RELEASE
ioct           pow       2, (p7+1)
iorigpch       =         3520                  ; ORIGINAL FREQ OF THE GLOCK SAMPLE
imaxamp        =         0.003                 ; OVERALL AMP FACTOR
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
irelease       =         p13                   ; TO EXTEND THE RELEASE PAST P3
p3             =         p3+irelease           ;
ipan           linrand   1                     ; RANDOM PAN FOR EACH NOTE

kenv           linseg    p4, p3-0.1, p4, 0.1, 0
aorig          diskin    "glocka5.aif", ifreq/iorigpch, 0
kfiltenv       line      ifreq*p13, p3, ifreq/5 ; LP FILTER ENVELOPE
afilt          tone      aorig, kfiltenv
asig           balance   afilt, aorig          ; NORMALIZE AMPLITUDE
asig           =         asig*imaxamp*kenv
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl
gaverbr        =         gaverbr+asigr
               endin

               instr     12                    ; INSTRUMENT TO PLAY GONG SAMPLE
; P4       =    LOUDNESS
; P5-7     =    PITCH NUM/DEN, OCT
; P8-10         NOT USED
; P11      =    PAN
ioct           pow       2, (p7-2)
iorigpch       =         55                    ; ORIGINAL FREQ OF THE GONG SAMPLE
imaxamp        =         0.003                 ; OVERALL AMP FACTOR
ifreq          =         gipref*ioct*p5/p6     ; CALCULATE FREQUENCY OF NOTE
ipan           =         (p11+1)/2             ; CONVERT PAN FROM -1/1 TO 0/1 SCALE

kenv           linseg    p4, p3-0.1, p4, 0.1, 0
aorig          diskin    "gong.aif", ifreq/iorigpch, 0
asig           =         aorig*imaxamp*kenv
asigl          =         asig*ipan*gklevell
asigr          =         asig*(1-ipan)*gklevelr
               outch     1, asigl, 2, asigr
gaverbl        =         gaverbl+asigl
gaverbr        =         gaverbr+asigr
               endin

               instr     99                    ; REVERB INSTRUMENT, RUNS ALWAYS, MUST BE NUMBERED LAST
averbl         reverb    gaverbl, 2            ; USE DIFFERENT REVERB ALGORITHMS
averbr         reverb2   gaverbr, 1.5, 0.3     ; FOR LEFT AND RIGHT CHANNELS
               outch     1, averbl*0.2+averbr*0.05, 2, averbl*0.05+averbr*0.2
gaverbl        =         0                     ; REINITIALIZE GLOBAL REVERB VARIABLES
gaverbr        =         0
               endin
</CsInstruments>
<CsScore>
f1   0  256   7 -1 100 -1 56 1 100 1 ; distortion for the bass

t 0.000 212.001
; ins  strt  dur  ref
i 1    0     0    15.238173
i 1    40    0    16.254051
i 1    44.5  0    15.238173
i 1    61    0    14.285787
i 1    72    0    15.238173
; ins  strt  dur
i 99   0     95
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 3    44.500  3.000  64    7    6    5    0     0     0     0    0       5
i 3    47.500  1.500  64    7    4    4    0     0     0     0    0       5
i 3    49.000  3.000  64    1    1    5    0     0     0     0    0       5
i 3    52.000  1.500  64    14   9    4    0     0     0     0    0       5
i 3    53.500  3.000  64    7    4    4    0     0     0     0    0       5
i 3    56.500  1.500  64    21   16   4    0     0     0     0    0       5
i 3    58.000  1.500  64    14   9    4    0     0     0     0    0       5
i 3    59.500  1.500  64    7    4    4    0     0     0     0    0       5
i 3    61.000  6.500  64    1    1    5    0     0     0     0    0       5
i 3    72.000  3.000  64    7    6    5    0     0     0     0    0       5
i 3    75.000  1.500  64    7    4    4    0     0     0     0    0       5
i 3    76.500  3.000  64    1    1    5    0     0     0     0    0       5
i 3    79.500  1.500  64    14   9    4    0     0     0     0    0       5
i 3    81.000  3.000  64    7    4    4    0     0     0     0    0       5
i 3    84.000  2.000  64    21   16   4    0     0     0     0    0       5
i 3    86.000  1.500  64    14   9    4    0     0     0     0    0       5
i 3    87.500  1.500  64    7    4    4    0     0     0     0    0       5
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 6    10.000  4.500  64    7    6    7    0     0     0     0    0       2
i 6    14.500  1.500  64    7    4    6    0     0     0     0    0       2
i 6    16.000  3.000  64    1    1    7    0     0     0     0    0       2
i 6    19.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    20.500  3.000  64    7    4    6    0     0     0     0    0       2
i 6    23.500  1.500  64    21   16   6    0     0     0     0    0       2
i 6    25.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    26.500  1.500  64    7    4    6    0     0     0     0    0       2
i 6    28.000  3.000  64    7    6    7    0     0     0     0    0       2
i 6    31.000  1.500  64    49   48   7    0     0     0     0    0       2
i 6    32.500  1.500  64    1    1    7    0     0     0     0    0       2
i 6    34.000  3.000  64    7    4    6    0     0     0     0    0       2
i 6    34.000  3.000  64    7    6    7    0     0     0     0    0       2
i 6    34.000  3.000  64    49   36   7    0     0     0     0    0       2
i 6    37.000  3.000  64    49   36   6    0     0     0     0    0       2
i 6    37.000  3.000  64    7    4    6    0     0     0     0    0       2
i 6    37.000  1.500  64    21   16   7    0     0     0     0    0       2
i 6    38.500  1.500  64    7    6    7    0     0     0     0    0       2
i 6    40.000  3.000  64    3    2    6    0     0     0     0    0       2
i 6    40.000  3.000  64    1    1    7    0     0     0     0    0       2
i 6    40.000  3.000  64    7    6    7    0     0     0     0    0       2
i 6    43.000  1.500  64    27   16   6    0     0     0     0    0       2
i 6    44.500  3.000  64    21   16   6    0     0     0     0    0       2
i 6    44.500  3.000  64    7    4    6    0     0     0     0    0       2
i 6    44.500  3.000  64    7    6    7    0     0     0     0    0       2
i 6    47.500  1.500  64    21   16   6    0     0     0     0    0       2
i 6    47.500  1.500  64    14   9    6    0     0     0     0    0       2
i 6    47.500  1.500  64    7    4    6    0     0     0     0    0       2
i 6    49.000  3.000  64    7    6    5    0     0     0     0    0       2
i 6    49.000  3.000  64    14   9    6    0     0     0     0    0       2
i 6    49.000  3.000  64    1    1    7    0     0     0     0    0       2
i 6    52.000  1.500  64    21   16   6    0     0     0     0    0       2
i 6    52.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    53.500  3.000  64    1    1    6    0     0     0     0    0       2
i 6    53.500  3.000  64    7    6    6    0     0     0     0    0       2
i 6    53.500  3.000  64    7    4    6    0     0     0     0    0       2
i 6    56.500  1.500  64    21   16   6    0     0     0     0    0       2
i 6    58.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    59.500  1.500  64    7    4    6    0     0     0     0    0       2
i 6    61.000  5.00   15    1    1    6    0     0     0     0    0       2
i 6    61.000  5.00   15    7    6    6    0     0     0     0    0       2
i 6    61.000  5.00   15    21   16   6    0     0     0     0    0       2
i 6    61.000  5.00   15    7    4    6    0     0     0     0    0       2
i 6    61.000  11.00  64    1    1    7    0     0     0     0    0       2
i 6    72.000  3.000  64    21   16   6    0     0     0     0    0       2
i 6    72.000  3.000  64    7    4    6    0     0     0     0    0       2
i 6    72.000  3.000  64    7    6    7    0     0     0     0    0       2
i 6    75.000  1.500  64    21   16   6    0     0     0     0    0       2
i 6    75.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    75.000  1.500  64    7    4    6    0     0     0     0    0       2
i 6    76.500  3.000  64    7    6    6    0     0     0     0    0       2
i 6    76.500  3.000  64    14   9    6    0     0     0     0    0       2
i 6    76.500  3.000  64    1    1    7    0     0     0     0    0       2
i 6    79.500  1.500  64    21   16   6    0     0     0     0    0       2
i 6    79.500  1.500  64    14   9    6    0     0     0     0    0       2
i 6    81.000  3.000  64    1    1    6    0     0     0     0    0       2
i 6    81.000  3.000  64    7    6    6    0     0     0     0    0       2
i 6    81.000  3.000  64    7    4    6    0     0     0     0    0       2
i 6    84.000  2.000  64    21   16   6    0     0     0     0    0       2
i 6    86.000  1.500  64    14   9    6    0     0     0     0    0       2
i 6    87.500  1.500  64    7    4    6    0     0     0     0    0       2
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13   p14
i 4    10.000  4.500  64    7    6    7    0     0     0     0    0       0.5   1
i 4    14.500  1.500  64    7    4    6    0     0     0     0    0       0.5   1
i 4    16.000  3.000  64    1    1    7    0     0     0     0    0       0.5   1
i 4    19.000  1.500  64    14   9    6    0     0     0     0    0       0.5   1
i 4    20.500  3.000  64    7    4    6    0     0     0     0    0       0.5   1
i 4    23.500  1.500  64    21   16   6    0     0     0     0    0       0.5   1
i 4    25.000  1.500  64    14   9    6    0     0     0     0    0       0.5   1
i 4    26.500  1.500  64    7    4    6    0     0     0     0    0       0.5   1
i 4    28.000  3.000  64    7    6    7    0     0     0     0    0       0.5   1
i 4    31.000  1.500  64    49   48   7    0     0     0     0    0       0.5   1
i 4    32.500  1.500  64    1    1    7    0     0     0     0    0       0.5   1
i 4    34.000  3.000  64    49   36   7    0     0     0     0    0       0.5   1
i 4    37.000  1.500  64    21   16   7    0     0     0     0    0       0.5   1
i 4    38.500  1.500  64    7    6    7    0     0     0     0    0       0.5   1
i 4    40.000  3.000  64    7    6    7    0     0     0     0    0       0.5   1
i 4    43.000  1.500  64    27   16   6    0     0     0     0    0       0.5   1
i 4    44.500  3.000  64    7    6    7    0     0     0     0    0       0.5   1
i 4    47.500  1.500  64    7    4    6    0     0     0     0    0       0.5   1
i 4    49.000  3.000  64    1    1    7    0     0     0     0    0       0.5   1
i 4    52.000  1.500  64    14   9    6    0     0     0     0    0       0.5   1
i 4    53.500  2.750  64    7    4    6    0     0     0     0    0       0.5   1
i 4    56.500  1.400  32    21   16   6    0     0     0     0    0       0.5   1
i 4    58.000  1.400  32    14   9    6    0     0     0     0    0       0.5   1
i 4    59.500  1.400  32    7    4    6    0     0     0     0    0       0.5   1
i 4    61.000  11.00  54    1    1    6    0     0     0     0    0       0.5   1
i 4    61.000  11.00  54    7    6    6    0     0     0     0    0       0.5   1
i 4    61.000  11.00  54    21   16   6    0     0     0     0    0       0.5   1
i 4    61.000  11.00  54    7    4    6    0     0     0     0    0       0.5   1
i 4    72.000  3.000  64    7    6    7    0     0     0     0    0       0.5   1
i 4    75.000  1.500  64    7    4    6    0     0     0     0    0       0.5   1
i 4    76.500  3.000  64    1    1    7    0     0     0     0    0       0.5   1
i 4    79.500  1.500  64    14   9    6    0     0     0     0    0       0.5   1
i 4    81.000  3.000  64    7    4    6    0     0     0     0    0       0.5   1
i 4    84.000  2.000  64    21   16   6    0     0     0     0    0       0.5   1
i 4    86.000  1.500  64    14   9    6    0     0     0     0    0       0.5   1
i 4    87.500  1.500  32    7    4    6    0     0     0     0    0       0.75  1
i 4    44.500  16.00  72    7    6    8    0     0     0     0    0       0.5   10
i 4    44.500  16.00  72    7    4    7    0     0     0     0    0       0.5   10
i 4    44.500  16.00  72    21   16   7    0     0     0     0    0       0.5   10
i 4    44.500  16.00  72    1    1    7    0     0     0     0    0       0.5   10
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 7    0.000   0.500  64    21   16   8    0     0     0     1    0       2
i 7    0.500   0.500  64    7    6    8    0     0     0     1    0       2
i 7    1.000   0.500  64    1    1    8    0     0     0     1    0       2
i 7    1.500   0.500  64    7    6    8    0     0     0     1    0       2
i 7    2.000   0.500  64    7    4    7    0     0     0     1    0       2
i 7    2.500   0.500  64    21   16   8    0     0     0     1    0       2
i 7    3.000   0.500  64    7    6    8    0     0     0     1    0       2
i 7    3.500   0.500  64    1    1    8    0     0     0     1    0       2
i 7    4.000   0.500  64    7    6    8    0     0     0     1    0       2
i 7    4.500   0.500  64    7    4    7    0     0     0     1    0       2
i 7    5.000   0.500  64    21   16   8    0     0     0     1    0       2
i 7    5.500   0.500  64    7    6    8    0     0     0     1    0       2
i 7    6.000   0.500  64    1    1    8    0     0     0     1    0       2
i 7    6.500   0.500  64    7    6    8    0     0     0     1    0       2
i 7    7.000   0.500  64    7    4    7    0     0     0     1    0       2
i 7    7.500   0.500  64    21   16   8    0     0     0     1    0       2
i 7    8.000   0.500  64    7    6    8    0     0     0     1    0       2
i 7    8.500   0.500  64    1    1    8    0     0     0     1    0       2
i 7    9.000   0.500  64    7    6    8    0     0     0     1    0       2
i 7    9.500   0.500  64    7    4    7    0     0     0     1    0       2
i 7    10.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    10.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    11.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    11.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    12.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    12.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    13.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    13.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    14.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    14.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    15.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    15.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    16.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    16.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    17.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    17.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    18.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    18.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    19.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    19.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    20.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    20.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    21.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    21.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    22.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    22.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    23.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    23.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    24.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    24.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    25.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    25.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    26.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    26.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    27.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    27.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    28.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    28.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    29.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    29.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    30.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    30.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    31.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    31.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    32.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    32.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    33.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    33.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    34.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    34.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    35.000  0.500  64    49   36   8    0     0     0     1    0       2
i 7    35.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    36.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    36.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    37.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    37.500  0.500  64    49   36   8    0     0     0     1    0       2
i 7    38.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    38.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    39.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    39.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    40.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    40.500  0.500  64    9    8    8    0     0     0     1    0       2
i 7    41.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    41.500  0.500  64    9    8    8    0     0     0     1    0       2
i 7    42.000  0.500  64    3    2    7    0     0     0     1    0       2
i 7    42.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    43.000  0.500  64    9    8    8    0     0     0     1    0       2
i 7    43.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    44.000  0.500  64    9    8    8    0     0     0     1    0       2
i 7    44.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    45.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    45.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    46.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    46.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    47.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    47.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    48.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    48.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    49.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    49.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    50.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    50.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    51.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    51.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    52.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    52.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    53.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    53.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    54.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    54.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    55.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    55.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    56.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    56.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    57.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    57.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    58.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    58.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    59.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    59.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    60.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    60.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    61.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    61.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    62.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    62.500  0.500  64    21   16   7    0     0     0     1    0       2
i 7    63.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    63.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    64.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    64.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    65.000  0.500  64    21   16   7    0     0     0     1    0       2
i 7    65.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    66.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    66.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    67.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    67.500  0.500  64    21   16   7    0     0     0     1    0       2
i 7    68.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    68.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    69.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    69.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    70.000  0.500  64    21   16   7    0     0     0     1    0       2
i 7    70.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    71.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    71.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    72.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    72.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    73.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    73.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    74.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    74.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    75.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    75.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    76.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    76.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    77.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    77.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    78.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    78.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    79.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    79.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    80.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    80.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    81.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    81.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    82.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    82.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    83.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    83.500  0.500  64    1    1    8    0     0     0     1    0       2
i 7    84.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    84.500  0.500  64    7    4    7    0     0     0     1    0       2
i 7    85.000  0.500  64    21   16   8    0     0     0     1    0       2
i 7    85.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    86.000  0.500  64    1    1    8    0     0     0     1    0       2
i 7    86.500  0.500  64    7    6    8    0     0     0     1    0       2
i 7    87.000  0.500  64    7    4    7    0     0     0     1    0       2
i 7    87.500  0.500  64    21   16   8    0     0     0     1    0       2
i 7    88.000  0.500  64    7    6    8    0     0     0     1    0       2
i 7    88.500  0.500  64    1    1    8    0     0     0     1    0       2
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan   endpan  p13  p14
i 8    0.000   0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    0.500   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    1.000   0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    1.500   0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    2.000   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    2.500   0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    3.000   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    3.500   0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    4.000   0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    4.500   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    5.000   0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    5.500   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    6.000   0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    6.500   0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    7.000   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    7.500   0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    8.000   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    8.500   0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    9.000   0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    9.500   0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    10.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    10.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    11.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    11.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    12.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    12.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    13.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    13.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    14.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    14.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    15.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    15.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    16.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    16.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    17.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    17.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    18.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    18.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    19.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    19.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    20.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    20.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    21.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    21.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    22.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    22.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    23.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    23.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    24.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    24.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    25.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    25.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    26.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    26.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    27.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    27.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    28.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    28.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    29.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    29.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    30.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    30.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    31.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    31.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    32.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    32.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    33.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    33.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    34.000  0.500  64    49   36   7    0     0     0     -0.8  0       2
i 8    34.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    35.000  0.500  64    7    4    5    0     0     0     -0.8  0       2
i 8    35.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    36.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    36.500  0.500  64    49   36   6    0     0     0     -0.8  0       2
i 8    37.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    37.500  0.500  64    7    4    5    0     0     0     -0.8  0       2
i 8    38.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    38.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    39.000  0.500  64    49   36   6    0     0     0     -0.8  0       2
i 8    39.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    40.000  0.500  64    3    2    5    0     0     0     -0.8  0       2
i 8    40.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    41.000  0.500  64    9    8    6    0     0     0     -0.8  0       2
i 8    41.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    42.000  0.500  64    9    8    6    0     0     0     -0.8  0       2
i 8    42.500  0.500  64    3    2    5    0     0     0     -0.8  0       2
i 8    43.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    43.500  0.500  64    9    8    6    0     0     0     -0.8  0       2
i 8    44.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    44.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    45.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    45.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    46.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    46.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    47.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    47.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    48.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    48.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    49.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    49.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    50.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    50.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    51.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    51.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    52.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    52.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    53.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    53.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    54.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    54.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    55.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    55.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    56.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    56.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    57.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    57.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    58.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    58.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    59.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    59.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    60.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    60.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    61.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    61.500  0.500  64    3    2    6    0     0     0     -0.8  0       2
i 8    62.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    62.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    63.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    63.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    64.000  0.500  64    3    2    6    0     0     0     -0.8  0       2
i 8    64.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    65.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    65.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    66.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    66.500  0.500  64    3    2    6    0     0     0     -0.8  0       2
i 8    67.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    67.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    68.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    68.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    69.000  0.500  64    3    2    6    0     0     0     -0.8  0       2
i 8    69.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    70.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    70.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    71.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    71.500  0.500  64    3    2    6    0     0     0     -0.8  0       2
i 8    72.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    72.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    73.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    73.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    74.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    74.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    75.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    75.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    76.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    76.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    77.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    77.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    78.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    78.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    79.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    79.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    80.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    80.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    81.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    81.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    82.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    82.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    83.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    83.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    84.000  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    84.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    85.000  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    85.500  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    86.000  0.500  64    21   16   6    0     0     0     -0.8  0       2
i 8    86.500  0.500  64    14   9    6    0     0     0     -0.8  0       2
i 8    87.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    87.500  0.500  64    1    1    6    0     0     0     -0.8  0       2
i 8    88.000  0.500  64    7    6    6    0     0     0     -0.8  0       2
i 8    88.500  0.500  64    21   16   6    0     0     0     -0.8  0       2
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 9    0.000   34.00  64    1    1    4    0     0     0     0    0       5
i 9    0.000   12.50  64    1    1    5    0     0     0     0    0       5
i 9    12.500  21.50  64    1    1    4    0     0     0     0    0       5
i 9    34.000  6.000  64    7    6    4    0     0     0     0    0       5
i 9    40.000  4.500  64    1    1    4    0     0     0     0    0       5
i 9    44.500  16.50  75    21   16   3    0     0     0     0    0       5
i 9    61.000  2.000  75    1    1    5    0     0     0     0    0       5
i 9    63.000  2.000  75    3    2    5    0     0     0     0    0       5
i 9    65.000  2.000  75    49   36   5    0     0     0     0    0       5
i 9    67.000  2.000  75    21   16   5    0     0     0     0    0       5
i 9    69.000  1.500  75    9    7    5    0     0     0     0    0       5
i 9    70.500  1.500  75    9    8    5    0     0     0     0    0       5
i 9    72.000  16.50  64    1    1    5    0     0     0     0    0       5
i 9    72.000  16.50  64    1    1    4    0     0     0     0    0       5
; ins  strt    dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 10   0.000   0.125  64    7    4    7    0     0     0     0    0       2
i 10   0.000   0.500  64    7    6    6    0     0     0     0    0       2
i 10   0.125   0.125  64    11   8    7    0     0     0     0    0       2
i 10   0.250   0.125  44    1    1    7    0     0     0     0    0       2
i 10   0.375   0.125  64    7    4    7    0     0     0     0    0       2
i 10   0.500   0.125  64    3    2    7    0     0     0     0    0       2
i 10   0.500   0.375  64    21   16   6    0     0     0     0    0       2
i 10   0.625   0.125  64    7    4    7    0     0     0     0    0       2
i 10   0.750   0.250  44    1    1    7    0     0     0     0    0       2
i 10   0.875   0.125  64    9    8    7    0     0     0     0    0       2
i 10   1.000   0.125  62    11   8    7    0     0     0     0    0       2
i 10   1.000   0.500  64    7    6    6    0     0     0     0    0       2
i 10   1.125   0.125  62    3    2    7    0     0     0     0    0       2
i 10   1.250   0.125  62    11   8    7    0     0     0     0    0       2
i 10   1.375   0.125  62    1    1    7    0     0     0     0    0       2
i 10   1.500   0.375  62    1    1    7    0     0     0     0    0       2
i 10   1.625   0.125  62    7    4    7    0     0     0     0    0       2
i 10   1.750   0.250  62    3    2    7    0     0     0     0    0       2
i 10   1.875   0.125  62    9    8    7    0     0     0     0    0       2
i 10   2.000   0.125  60    11   8    7    0     0     0     0    0       2
i 10   2.000   0.250  64    21   16   6    0     0     0     0    0       2
i 10   2.125   0.375  60    1    1    7    0     0     0     0    0       2
i 10   2.375   0.125  60    3    2    7    0     0     0     0    0       2
i 10   2.500   0.166  60    9    8    7    0     0     0     0    0       2
i 10   2.500   0.500  64    7    6    6    0     0     0     0    0       2
i 10   2.666   0.167  60    1    1    7    0     0     0     0    0       2
i 10   2.833   0.167  60    11   8    7    0     0     0     0    0       2
i 10   3.000   0.143  58    1    1    7    0     0     0     0    0       2
i 10   3.000   0.428  64    21   16   6    0     0     0     0    0       2
i 10   3.143   0.143  58    9    8    7    0     0     0     0    0       2
i 10   3.285   0.215  58    1    1    7    0     0     0     0    0       2
i 10   3.428   0.144  58    9    8    7    0     0     0     0    0       2
i 10   3.500   0.500  64    7    6    6    0     0     0     0    0       2
i 10   3.571   0.143  58    7    4    7    0     0     0     0    0       2
i 10   3.714   0.143  58    3    2    7    0     0     0     0    0       2
i 10   3.856   0.144  58    7    4    7    0     0     0     0    0       2
i 10   4.000   0.500  64    21   16   6    0     0     0     0    0       2
i 10   4.166   0.167  56    7    4    7    0     0     0     0    0       2
i 10   4.333   0.166  56    9    8    7    0     0     0     0    0       2
i 10   4.500   0.500  64    21   16   6    0     0     0     0    0       2
i 10   4.666   0.167  56    11   8    7    0     0     0     0    0       2
i 10   4.833   0.167  56    1    1    7    0     0     0     0    0       2
i 10   5.000   0.500  64    7    6    6    0     0     0     0    0       2
i 10   5.166   0.167  54    7    4    7    0     0     0     0    0       2
i 10   5.500   0.199  54    11   8    7    0     0     0     0    0       2
i 10   5.500   0.399  44    1    1    7    0     0     0     0    0       2
i 10   5.699   0.301  54    1    1    7    0     0     0     0    0       2
i 10   5.899   0.200  54    3    2    7    0     0     0     0    0       2
i 10   6.000   0.500  64    7    6    6    0     0     0     0    0       2
i 10   6.100   0.200  52    9    8    7    0     0     0     0    0       2
i 10   6.300   0.200  52    11   8    7    0     0     0     0    0       2
i 10   6.500   0.199  52    1    1    7    0     0     0     0    0       2
i 10   6.500   0.399  64    3    2    7    0     0     0     0    0       2
i 10   6.699   0.301  52    3    2    7    0     0     0     0    0       2
i 10   6.899   0.200  52    9    8    7    0     0     0     0    0       2
i 10   7.000   0.500  64    21   16   6    0     0     0     0    0       2
i 10   7.100   0.200  50    11   8    7    0     0     0     0    0       2
i 10   7.500   0.199  50    1    1    7    0     0     0     0    0       2
i 10   7.500   0.500  64    7    6    6    0     0     0     0    0       2
i 10   7.699   0.200  50    3    2    7    0     0     0     0    0       2
i 10   7.899   0.200  50    11   8    7    0     0     0     0    0       2
i 10   8.000   0.500  64    21   16   6    0     0     0     0    0       2
i 10   8.100   0.200  48    9    8    7    0     0     0     0    0       2
i 10   8.300   0.200  48    7    4    7    0     0     0     0    0       2
i 10   8.500   0.250  48    11   8    7    0     0     0     0    0       2
i 10   8.500   0.500  64    7    6    6    0     0     0     0    0       2
i 10   9.000   0.250  46    7    4    7    0     0     0     0    0       2
i 10   9.000   0.500  44    1    1    7    0     0     0     0    0       2
i 10   9.500   0.250  46    3    2    7    0     0     0     0    0       2
i 10   9.500   0.500  64    21   16   6    0     0     0     0    0       2
i 10   9.750   0.250  46    7    4    7    0     0     0     0    0       2
i 10   10.000  0.500  64    7    6    6    0     0     0     0    0       2
i 10   10.250  0.250  44    3    2    7    0     0     0     0    0       2
i 10   10.500  0.500  64    21   16   6    0     0     0     0    0       2
i 10   10.750  0.250  44    7    4    7    0     0     0     0    0       2
i 10   11.000  0.500  64    7    6    6    0     0     0     0    0       2
i 10   11.166  0.167  42    9    8    7    0     0     0     0    0       2
i 10   11.499  0.167  42    11   8    7    0     0     0     0    0       2
i 10   11.500  0.500  44    1    1    7    0     0     0     0    0       2
i 10   11.833  0.167  42    9    8    7    0     0     0     0    0       2
i 10   12.000  0.500  64    21   16   6    0     0     0     0    0       2
i 10   12.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   13.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   13.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   14.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   14.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   15.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   15.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   16.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   16.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   17.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   17.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   18.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   18.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   19.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   19.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   20.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   20.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   21.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   21.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   22.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   22.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   23.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   23.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   24.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   24.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   25.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   25.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   26.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   26.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   27.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   27.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   28.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   28.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   29.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   29.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   30.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   30.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   31.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   31.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   32.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   32.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   33.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   33.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   34.000  0.500  64    7    4    7    0     0     0     0    0       0.3
i 10   34.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   35.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   35.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   36.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   36.500  0.500  64    7    4    7    0     0     0     0    0       0.3
i 10   37.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   37.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   38.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   38.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   39.000  0.500  64    7    4    7    0     0     0     0    0       0.3
i 10   39.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   40.000  0.500  64    1    1    6    0     0     0     0    0       0.3
i 10   40.500  0.500  64    9    8    6    0     0     0     0    0       0.3
i 10   41.000  0.500  64    1    1    6    0     0     0     0    0       0.3
i 10   41.500  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   42.000  0.500  64    9    8    6    0     0     0     0    0       0.3
i 10   42.500  0.500  64    1    1    6    0     0     0     0    0       0.3
i 10   43.000  0.500  64    9    8    6    0     0     0     0    0       0.3
i 10   43.500  0.500  64    1    1    6    0     0     0     0    0       0.3
i 10   44.000  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   44.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   45.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   45.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   46.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   46.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   47.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   47.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   48.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   48.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   49.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   49.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   50.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   50.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   51.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   51.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   52.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   52.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   53.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   53.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   54.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   54.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   55.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   55.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   56.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   56.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   57.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   57.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   58.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   58.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   59.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   59.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   60.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   60.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   61.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   61.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   62.000  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   62.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   63.000  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   63.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   64.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   64.500  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   65.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   65.500  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   66.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   66.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   67.000  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   67.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   68.000  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   68.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   69.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   69.500  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   70.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   70.500  0.500  64    3    2    6    0     0     0     0    0       0.3
i 10   71.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   71.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   72.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   72.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   73.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   73.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   74.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   74.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   75.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   75.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   76.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   76.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   77.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   77.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   78.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   78.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   79.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   79.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   80.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   80.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   81.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   81.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   82.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   82.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   83.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   83.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   84.000  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   84.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   85.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   85.500  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   86.000  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   86.500  0.500  44    1    1    7    0     0     0     0    0       0.3
i 10   87.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   87.500  0.500  64    7    6    6    0     0     0     0    0       0.3
i 10   88.000  0.500  64    21   16   6    0     0     0     0    0       0.3
i 10   88.500  0.500  64    7    6    6    0     0     0     0    0       0.3
; ins  strt   dur    loud  num  den  oct  num2  den2  oct2  pan  endpan  p13  p14
i 12   0.000  12.00  150   1    1    3    0     0     0     0    0
i 12   0.000  12.00  100   1    1    4    0     0     0     0    0
</CsScore>
</CsoundSynthesizer>
