<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 3507.csd: Et Vitam Venturi III, a New Rendition
; Arthur B. Hunkins. From The Csound Book, CD-ROM chapter 35. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifreq1   init      400               ; THE FIRST PITCH, FROM 350 TO 500 HZ
gicar     init      1                 ; MODULATION: 1 = LITTLE, 2 = LITTLE, VARIABLE, 3 = A LOT, 4 = A LOT, VARIABLE
gicar1    =         (gicar == 1 ? .38 : 1.1)

          instr     10                ; THE WORK OF SCORE-11: RANDOM TIMES AND BELLS
          seed      p4                ; 0: ANOTHER PIECE EVERY TIME
idur      random    13, 19
          event_i   "i", 1, 0, idur, 1, 0, 5, 3
          event_i   "i", 1, idur, 99, 2, 0, 6, 0
          event_i   "i", 1, 33, 3, 0, 0, 0, 3
ix        random    .7, 1.2
          event_i   "i", 2, 36, 99, 0, 0, 7, 0, ix
ion       random    48, 58
ibell     random    0, 40
ix        random    .7, 1.2
          event_i   "i", 3, ion, 99, int(ibell), 0, 7, 0, ix
icount    =         0
while icount < 10 do
; END THE OLD BELL IN SIX SECONDS, REST, AND START A NEW ONE
istart    =         70+33*icount
ins       =         2+icount%2
          event_i   "i", ins, istart, 6, 0, 0, 0, 6, 0
irest     random    5, 15
ibell     random    0, 40
ix        random    .7, 1.2
          event_i   "i", ins, istart+6+irest, 99, int(ibell), 0, 7, 0, ix
icount    =         icount+1
od
          event_i   "i", 2, 400, 6, 0, 0, 0, 6, 0
irest     random    5, 15
          event_i   "i", 1, 406+irest, 99, 2, 0, 6, 0
          event_i   "i", 3, 432, 6, 0, 0, 0, 6, 0
idur      random    14, 20
          event_i   "i", 1, 432, idur, 0, 0, 0, 3
          event_i   "i", 1, 432+idur, 99, 1, 0, 5, 0
          event_i   "i", 1, 461, 4.5, 0, 0, 0, 4.5
          endin

          instr     1                 ; THE FUNDAMENTAL
          tigoto    skip              ; A TIED NOTE KEEPS ITS FREQUENCY
ifreq     =         gifreq1
if        p4 == 2 igoto over
iamp      =         .24
ipan      =         1
icamp     =         (gicar > 2 ? .3 : 0)
          igoto     skip
over:
iamp      =         .382
ipan      =         2
icamp     =         (gicar > 2 ? .7 : .2)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp*511, 2
kamp2     linseg    0, p6, 1, p3-p6-p7, 1, p7, icamp*.5
kamp2     table     kamp2*511, 2
krand     randi     kamp*ifreq*.0086, 500, -.5 ; RANDOM FREQUENCY MODULATION
a1        foscil    iamp*kamp, ifreq+krand, 1, 1, kamp2*icamp, 1, -1
kpan      =         (ipan == 1 ? kamp2*.5 : 1-(kamp2*.5))
a2, a3, a4, a5 pan  a1, kpan, 1, 4, 1
          outch     1, a2, 2, a3
if        p3 < 99 goto fin
          ihold
fin:
          endin

          instr     2, 3              ; THE BELLS. EACH ONE CHANGES THE FREQUENCY OF THE NEXT
          tigoto    skip
ifreq     =         gifreq1
ipan      =         (p4 < 20 ? 1 : 2)
icamp     =         (int(gicar*.5) == (gicar*.5) ? p8 : gicar1)
icamp     =         (gicar == 2 ? icamp*.4 : icamp)
idiv      =         int(p4/8)
ifac      =         p4-(idiv*8)       ; WHICH OF THE EIGHT BELLS
icfreq    table     ifac, 3
icfreq2   =         (p4 > 23 ? -icfreq : icfreq)
ifreq2    =         gifreq1*icfreq2
ifreq3    =         gifreq1+ifreq2
; STAY BETWEEN 260 AND 1050 HZ
ifreq3    =         (ifreq3 > 1050 ? gifreq1-ifreq2 : ifreq3)
gifreq1   =         (ifreq3 < 260 ? gifreq1-ifreq2 : ifreq3)
skip:
kamp      linen     1, p6, p3, p7
kamp      table     kamp*511, 2
kamp2     linseg    0, p6, 1, p3-p6-p7, 1, p7, .5
kamp2     table     kamp2*511, 2
krand     randi     kamp*ifreq*.0028, 500, -.5
a1        foscil    .424*kamp, ifreq+krand, 1, icfreq, kamp2*icamp, 1, -1
kpan      =         (ipan == 1 ? .5-(kamp2*.5) : (kamp2*.5)+.5)
a2, a3, a4, a5 pan  a1, kpan, 1, 4, 1
          outch     1, a2, 2, a3
if        p3 < 99 goto fin
          ihold
fin:
          endin
</CsInstruments>
<CsScore>
f1   0  2048  10 1                               ; SINE
f2   0  512   8 0 256 .3 256 1 256 2             ; LOUDNESS CURVE
f3   0  8     -2 .44 .42 .39 .37 .31 .29 .24 .22 ; THE EIGHT BELLS: MODULATOR FREQUENCIES
f4   0  8193  -9 .25 1 0                         ; A QUARTER OF A SINE, FOR THE PANNING

; ins  strt  dur  seed
i 10   0     .1   5
f0 466
</CsScore>
</CsoundSynthesizer>
