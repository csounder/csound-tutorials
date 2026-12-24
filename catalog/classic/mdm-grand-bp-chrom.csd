<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-grand-bp-chrom.csd: Piano in Thirteen Steps
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     2, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

gi2       sfload    "sf_GrandPiano.sf2"

; sfilist  gi2
; sfplist  gi2
          sfpassign 0, gi2

          instr     1
ifreq     cpstuni   p4, gipierce
iamp      =         2*p5/127

inum      =         p4
ivel      =         p5

kamp      linsegr   1, 1, 1, 1, 0
kfreq     init      1
a1, a2    sfplay    ivel, 1, kamp*iamp, ifreq/16, 0, 0
          outs      a1/14895, a2/14895
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
