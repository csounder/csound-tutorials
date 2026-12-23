<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 4001.csd: Wind from a Voice
; Luca Pavan. From The Csound Book, CD-ROM chapter 40. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; WIND
idur      =         p3
iamp      =         p4
itime     =         p5
ipitch    =         p6
ifunc     =         p7
kamp      linen     iamp, .5, idur, 2
ktime     oscili    itime, 1/idur, ifunc ; HOW MANY TIMES LONGER
kpitch    oscili    ipitch, 1/idur, ifunc ; THE PITCH, FROM THE SAME RANDOM TABLE
ktime     =         (ktime < .01 ? .01 : ktime)
asig      sndwarp   1, ktime, kpitch, 1, 0, 800, 400, 1, 9, 0
          outall    asig*kamp
          endin
</CsInstruments>
<CsScore>
f1   0  262144 1 "voice.flac" 0 0 0 ; FIVE SECONDS OF A SINGING VOICE
f9   0  16384 9 .5 1 0             ; HALF SINE FOR SNDWARP
f10  0  512   -21 9 1 1 2          ; BETA DISTRIBUTION, 512 POINTS
f11  0  256   -21 9 1 1 2          ; BETA DISTRIBUTION, 256 POINTS
f12  0  128   -21 9 1 1 2          ; BETA DISTRIBUTION, 128 POINTS
f13  0  64    -21 9 1 1 2          ; BETA DISTRIBUTION, 64 POINTS
f14  0  32    -21 9 1 1 2          ; BETA DISTRIBUTION, 32 POINTS

; THE TIME IS UP TO 150 TIMES LONGER, THE PITCH UP TO .1
; ins  strt  dur  amp  time  pitch  func
i 1    0     12   .7   150   .1     10
i 1    13    12   .7   100   .2     11
i 1    26    12   .7   50    .4     12
i 1    39    12   .7   50    .4     13

; THE SHORT TABLE: WIDE STEPS
; ins  strt  dur  amp  time  pitch  func
i 1    52    12   .7   50    .4     14
</CsScore>
</CsoundSynthesizer>
