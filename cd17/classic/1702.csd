<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1702.csd: A Hybrid of Brass and Violin
; Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                 ; THE BASE OF ONE SOUND AND THE SUPPLEMENT OF ANOTHER
kfreq     =         cpspch(p4)/261.6  ; BOTH SOUNDS ARE A MIDDLE C
kbamp     =         p5                ; BASE
kaamp     =         p6                ; ATTACK
ksamp     =         p7                ; SUSTAIN
kramp     =         p8                ; RELEASE
ksmod1    =         p9/p3
ksmod2    =         p10/p3
          if        p11==2 goto two
ab        adsyn     kbamp, kfreq, ksmod1, "brass_base.het"
aa        adsyn     kaamp, kfreq, ksmod2, "violin_sup_a.het"
as        adsyn     ksamp, kfreq, ksmod2, "violin_sup_s.het"
ar        adsyn     kramp, kfreq, ksmod2, "violin_sup_r.het"
          goto      finish
two:
ab        adsyn     kbamp, kfreq, ksmod1, "violin_base.het"
aa        adsyn     kaamp, kfreq, ksmod2, "brass_sup_a.het"
as        adsyn     ksamp, kfreq, ksmod2, "brass_sup_s.het"
ar        adsyn     kramp, kfreq, ksmod2, "brass_sup_r.het"
finish:
atot      =         ab+aa+as+ar
          outall    atot
          endin

          instr     2                 ; THE ORIGINAL SOUNDS
asig      adsyn     p5, 1, p6/p3, p4
          outall    asig
          endin
</CsInstruments>
<CsScore>
; BRASS AND VIOLIN
; ins  strt  dur  file          amp  length
i 2    0     1    "brass.het"   1.2  1
i 2    1.4   1.2  "violin.het"  .8   1.2

; BASE OF THE BRASS, SUPPLEMENT OF THE VIOLIN
; ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    3     1.2  8.00  1.2   .8      .8       .8       1        1.2      1

; BASE OF THE VIOLIN, SUPPLEMENT OF THE BRASS
; ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    4.6   1.2  8.00  .8    1.2     1.2      1.2      1.2      1        2

; SHORT NOTES WITH A STRONG ATTACK, AND A LONG ONE WITH A WEAK ATTACK
; ins  strt  dur  pch   base  attack  sustain  release  length1  length2  type
i 1    6.2   .3   8.00  1.2   1.6     .4       .4       1        1.2      1
i 1    6.5   .3   8.04  1.2   1.6     .4       .4       1        1.2      1
i 1    6.8   .3   8.07  1.2   1.6     .4       .4       1        1.2      1
i 1    7.1   1.5  9.00  1.2   .2      1.2      .8       1        1.2      1
</CsScore>
</CsoundSynthesizer>
