<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1701.csd: The Base and the Supplement of a Sound
; Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; PLAYS ONE HET FILE, WITH A DURATION AND A FREQUENCY FACTOR
idur      =         p3
ksmod     =         p5/idur           ; P5 = DURATION OF THE SAMPLED SOUND
asig      adsyn     p6, p7, ksmod, p4
          outall    asig
          endin
</CsInstruments>
<CsScore>
; THE VIOLIN
; ins  strt  dur  file                length  amp  freq
i 1    0     1.2  "violin.het"        1.2     .8   1

; THE BASE
; ins  strt  dur  file                length  amp  freq
i 1    1.7   1.2  "violin_base.het"   1.2     .8   1

; THE SUPPLEMENT: ATTACK
; ins  strt  dur  file                length  amp  freq
i 1    3.4   1.2  "violin_sup_a.het"  1.2     .8   1

; SUSTAIN
; ins  strt  dur  file                length  amp  freq
i 1    5.1   1.2  "violin_sup_s.het"  1.2     .8   1

; RELEASE
; ins  strt  dur  file                length  amp  freq
i 1    6.8   1.2  "violin_sup_r.het"  1.2     .8   1

; ALL FOUR TOGETHER
; ins  strt  dur  file                length  amp  freq
i 1    8.5   1.2  "violin_base.het"   1.2     .8   1
i 1    8.5   1.2  "violin_sup_a.het"  1.2     .8   1
i 1    8.5   1.2  "violin_sup_s.het"  1.2     .8   1
i 1    8.5   1.2  "violin_sup_r.het"  1.2     .8   1

; THE VIOLIN, THREE TIMES LONGER
; ins  strt  dur  file                length  amp  freq
i 1    10.2  3.6  "violin.het"        1.2     .8   1
</CsScore>
</CsoundSynthesizer>
