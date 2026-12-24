<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; berklee-toot21.csd: Toot 21: Vibrato on a Plucked String
; Haddad. From The Csound Catalog: Berklee College of Music, students of Richard Boulanger. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     21
ifunc     =         p8                         ; P8=WAVETABLE
iparm1    =         .7                         ; PLUCK STRECHED
iamp      =         ampdb(p4)                  ; P4=AMP IN DB
inote     =         cpspch(p5)
iattack   =         p6                         ; P5=FREQ.
iscale    =         iamp*.333                  ; SCALE AMP AT INIT.
istart    =         iattack*.333               ; VIB. START
isus      =         istart*.555                ; VIB.SUS
irel      =         .07                        ; VIB.REL
asig1     pluck     ampdb(p4), p5, p5, 0, 2, 1
k3        linseg    0, istart, isus, irel, p4  ; P6=ATTACK FOR NOTE
k2        oscil     k3, p7, ifunc              ; P7=VIB RATE
k1        linen     iscale, p6, p3, p9
a2        oscili    k1, inote*1.004+k2, ifunc
a1        oscili    k1, inote+k2, ifunc
a1        =         a1 + a2
          outall    (a1 + (asig1*.5))/11299
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 1 1 1 .7 .54 .3  ; PULSE

t 0 60 5 100
; inst start dur. amp. freq. attack vib.rt wavetable rel
i 21   0     4    75   8.00  .9     7      1         .7
i 21   3.3   1.7  80   7.10  .7     7      1         .7
i 21   5     4    75   8.00  .9     7      1         .7
i 21   8.3   1.9  80   7.10  .7     7      1         .7
e
</CsScore>
</CsoundSynthesizer>
