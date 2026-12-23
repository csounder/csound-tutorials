<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4002.csd: Wind through a Bell
; Luca Pavan. From The Csound Book, CD-ROM chapter 40. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; WIND, WITH OR WITHOUT THE BANK OF FILTERS
idur      =         p3
iamp      =         p4
itime     =         p5
ipitch    =         p6
ifunc     =         p7
ifilt     =         p8
kamp      linen     iamp, .5, idur, 2
ktime     oscili    itime, 1/idur, ifunc ; HOW MANY TIMES LONGER
kpitch    oscili    ipitch, 1/idur, ifunc ; THE PITCH, FROM THE SAME RANDOM TABLE
ktime     =         (ktime < .01 ? .01 : ktime)
asig      sndwarp   1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0
arampsig1 =         kamp*asig
arampsig  =         arampsig1
          if        ifilt == 0 goto cont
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
          outall    arampsig
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "voice.flac" 0 0 0 ; FIVE SECONDS OF A SINGING VOICE
f9   0  16384 9 .5 1 0             ; HALF SINE FOR SNDWARP
f10  0  512   -21 9 1 1 2          ; BETA DISTRIBUTION, 512 POINTS
f12  0  128   -21 9 1 1 2          ; BETA DISTRIBUTION, 128 POINTS

; WITHOUT THE FILTERS
; ins  strt  dur  amp  time  pitch  func  filt
i 1    0     14   .7   150   .2     10    0

; WITH THE FILTERS
; ins  strt  dur  amp  time  pitch  func  filt
i 1    15    14   .7   150   .2     10    1
i 1    30    20   .7   50    .4     12    1
</CsScore>
</CsoundSynthesizer>
