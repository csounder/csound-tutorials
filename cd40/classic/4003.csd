<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4003.csd: Sound that Circles
; Luca Pavan. From The Csound Book, CD-ROM chapter 40. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbsig1 init      0
garvbsig2 init      0

          instr     1                 ; THE IMPOSSIBLE PLANET
idur      =         p3
iamp      =         p4
iattack   =         p6
irelease  =         p7
ifcmin    =         p8                ; LOWEST CENTRAL FREQUENCY
ifcmax    =         p9                ; HIGHEST
kband     =         p10
icircles  =         p13               ; NUMBER OF SOUND ROTATIONS
itime     =         p14
ipitch    =         p15
ifunc     =         p17
kamp      linen     iamp, iattack, idur, irelease
kpan1     oscili    p11, icircles/idur, 6
kpan2     oscili    p12, icircles/idur, 5
ktime     oscili    itime, 1/idur, ifunc ; HOW MANY TIMES LONGER
kpitch    oscili    ipitch, 1/idur, ifunc ; THE PITCH, FROM THE SAME RANDOM TABLE
ktime     =         (ktime < .01 ? .01 : ktime)
asig      sndwarp   1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0
arampsig1 =         kamp*asig
arampsig  =         arampsig1
          if        p18 == 0 goto cont
; THE PARTIALS OF AN ORCHESTRA BELL
a1        reson     arampsig1, 1214.4, 20
a2        reson     arampsig1, 1760, 20
a3        reson     arampsig1, 2376, 20
a4        reson     arampsig1, 3929.2, 20
a5        reson     arampsig1, 5869.6, 20
a6        reson     arampsig1, 8201.6, 20
a7        reson     arampsig1, 14022.8, 20
arampsig2 =         a1+a2+a3+a4+a5+a6+a7
arampsig  balance2  arampsig2, arampsig1
cont:
; THE HIGH FREQUENCIES GO AWAY WHEN THE SOUND IS BEHIND YOU
kcentro   oscili    ifcmax, icircles/idur, 7
autfilt1  butterbp  arampsig*kpan1, ifcmin+kcentro, kband
autfilt2  butterbp  arampsig*kpan2, ifcmin+kcentro, kband
krevhdif  oscili    .5, icircles/idur, 8
arev1     reverb2   autfilt1, 3, .5+krevhdif
arev2     reverb2   autfilt2, 3, .5+krevhdif
aout1     =         autfilt1+arev1*.2
aout2     =         autfilt2+arev2*.3
          if        p16 == 1 goto endtwo ; THE DIRECTION OF THE ROTATION
          outch     1, aout1, 2, aout2
garvbsig1 =         garvbsig1+aout1*.2
garvbsig2 =         garvbsig2+aout2*.3
          goto      endtot
endtwo:
          outch     1, aout2, 2, aout1
garvbsig1 =         garvbsig1+aout2*.2
garvbsig2 =         garvbsig2+aout1*.3
endtot:
          endin

          instr     99                ; GLOBAL REVERB, WITHOUT THE LOWEST FREQUENCIES
asig1     reverb    garvbsig1, 3
asig2     reverb    garvbsig2, 2.5
asig1     butterhp  asig1, 65
asig2     butterhp  asig2, 65
          outch     1, asig1, 2, asig2
garvbsig1 =         0
garvbsig2 =         0
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "voice.flac" 0 0 0 ; FIVE SECONDS OF A SINGING VOICE
f5   0  512   7 1 256 0 256 1       ; ONE TURN, RIGHT
f6   0  512   7 0 256 1 256 0       ; ONE TURN, LEFT
f7   0  1024  7 0 256 1 256 0 512 0 ; HIGH FREQUENCIES IN FRONT, NONE BEHIND
f8   0  1024  7 1 256 0 256 1 512 1 ; REVERB DAMPING FOR ONE TURN
f9   0  16384 9 .5 1 0              ; HALF SINE FOR SNDWARP
f10  0  512   -21 9 1 1 2           ; BETA DISTRIBUTION, 512 POINTS

; FOUR TURNS IN 16 SECONDS
; ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    0     16   .5   0     .5   3    200   5000  5000  1     1     4    60    .4     0    10    0

; THE OTHER DIRECTION
; ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    17    16   .5   0     .5   3    200   5000  5000  1     1     4    60    .4     1    10    0

; SIXTEEN TURNS, WITH THE FILTERS
; ins  strt  dur  amp  skip  atk  rel  fmin  fmax  band  panL  panR  rot  time  pitch  dir  func  filt
i 1    34    16   .5   0     .5   3    200   5000  5000  1     1     16   60    .4     0    10    1
; ins  strt  dur
i 99   0     54
</CsScore>
</CsoundSynthesizer>
