<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 203.csd: 48 Tones in an Octave
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     203
ioct      =         int(p5)           ; THE OCTAVE
ipchclass =         100*frac(p5)      ; THE PITCH CLASS NUMBER (0-47)
ifreq     =         cpsoct(ioct+ipchclass/48) ; CONVERTED TO OCT FORMAT
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      p4*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
; TWELVE SEMITONES
; ins  strt  dur  amp  pch
i 203  0     0.3  .4   8.00
i 203  0.2   0.3  .4   8.04
i 203  0.4   0.3  .4   8.08
i 203  0.6   0.3  .4   8.12
i 203  0.8   0.3  .4   8.16
i 203  1     0.3  .4   8.20
i 203  1.2   0.3  .4   8.24
i 203  1.4   0.3  .4   8.28
i 203  1.6   0.3  .4   8.32
i 203  1.8   0.3  .4   8.36
i 203  2     0.3  .4   8.40
i 203  2.2   0.3  .4   8.44
i 203  2.4   0.3  .4   9.00

; TWELVE EIGHTHS OF TONES
; ins  strt  dur  amp  pch
i 203  3     0.3  .4   8.00
i 203  3.2   0.3  .4   8.01
i 203  3.4   0.3  .4   8.02
i 203  3.6   0.3  .4   8.03
i 203  3.8   0.3  .4   8.04
i 203  4     0.3  .4   8.05
i 203  4.2   0.3  .4   8.06
i 203  4.4   0.3  .4   8.07
i 203  4.6   0.3  .4   8.08
i 203  4.8   0.3  .4   8.09
i 203  5     0.3  .4   8.10
i 203  5.2   0.3  .4   8.11
i 203  5.4   0.3  .4   8.12
</CsScore>
</CsoundSynthesizer>
