<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1704.csd: An Instrument with Two Sampled Sounds
; Fabio P. Bertolotti. From The Csound Book, CD-ROM chapter 17. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
idur      =         (p3>.1 ? p3 : .1) ; DURATION IN SECONDS, 0.1 MINIMUM
ifreq     =         cpspch(p4)        ; FREQUENCY
iamp      =         p5                ; AMPLITUDE, IN RANGE 0 TO 1
irise     =         p6                ; START VALUE FOR THE AMPLITUDE ENVELOPE
                                      ; (NONZERO FOR A LEGATO EFFECT)
; THE CELLO IS AN F OF 175 HZ, 1.53 SECONDS LONG. THE VIOLIN IS A C OF 261.6 HZ, 1.21 SECONDS LONG
iper      =         (ifreq<214 ? 1.53 : 1.21)
; CRESCENDO AMPLITUDE ENVELOPE
kresc     linseg    irise, idur/3, iamp, idur/3, iamp, idur/3, irise*iamp
; COMPUTE KSMOD FOR ADSYN SUCH THAT THERE IS A NICE STACCATO AT THE BEGINNING OF SHORT NOTES
ia0       =         iper/(4*idur)
ia1       =         sqrt(idur/iper)
iaa       =         (ia0>ia1 ? ia0 : ia1)
ikk       =         (iaa*iper/idur)/(1-exp(-iaa))
ksmod     expon     ikk, idur, ikk*exp(-iaa)
; THE WEIGHTS OF THE BASE AND THE SUPPLEMENTS DEPEND ON THE AMPLITUDE
kbamp     =         1-iamp/3          ; BASE DATA FROM 1 TO 0.66
kaamp     =         3*iamp            ; SUPPLEMENTS FROM 0 TO 3
ksamp     =         2*iamp            ; AND FROM 0 TO 2
kramp     =         2*iamp
; CHOOSE ONE OF THE TWO SAMPLED SOUNDS
          if        ifreq<214 goto sound1
kfreq     =         ifreq/261.6
ab        adsyn     kbamp, kfreq, ksmod, "violin_base.het"
aa        adsyn     kaamp, kfreq, ksmod, "violin_sup_a.het"
as        adsyn     ksamp, kfreq, ksmod, "violin_sup_s.het"
ar        adsyn     kramp, kfreq, ksmod, "violin_sup_r.het"
          goto      finish
sound1:
kfreq     =         ifreq/175
ab        adsyn     kbamp, kfreq, ksmod, "cello_base.het"
aa        adsyn     kaamp, kfreq, ksmod, "cello_sup_a.het"
as        adsyn     ksamp, kfreq, ksmod, "cello_sup_s.het"
ar        adsyn     kramp, kfreq, ksmod, "cello_sup_r.het"
finish:
atot      =         ab+aa+as+ar
          outall    atot*kresc*p7
          endin
</CsInstruments>
<CsScore>
; A RISING LINE WITH A CRESCENDO
; ins  strt  dur   pch   amp  rise  level
i 1    0     1.2   7.00  0.4  0     1.2
i 1    1     0.45  7.07  0.5  0.2   1.2
i 1    1.4   0.45  8.0   0.6  0.2   1.2
i 1    1.8   0.45  8.04  0.7  0.2   1.2
i 1    2.2   1.6   8.07  0.8  0.3   1.2

; SHORT, LOUD NOTES
; ins  strt  dur   pch   amp  rise  level
i 1    3.8   0.2   8.05  0.9  0.8   1.2
i 1    4.05  0.2   8.04  0.9  0.8   1.2
i 1    4.3   0.2   8.02  0.9  0.8   1.2
i 1    4.55  0.2   7.11  0.9  0.8   1.2

; A SOFT CHORD
; ins  strt  dur   pch   amp  rise  level
i 1    4.8   2.4   8.0   0.3  0     1.2
i 1    4.8   2.4   7.04  0.3  0     1.2
i 1    4.8   2.4   6.09  0.4  0     1.2
</CsScore>
</CsoundSynthesizer>
