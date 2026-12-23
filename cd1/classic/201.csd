<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 201.csd: A Tuning Table for the Mbira
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     201               ; TUNING FROM A TABLE OF FREQUENCIES
ioct      =         int(p5)           ; THE OCTAVE PART OF THE PITCH
ipchclass =         100*frac(p5)      ; THE PITCH CLASS NUMBER (0-11)
ipch      table     ipchclass+.5, 1   ; ANY FRACTION LEFT WILL BE TRUNCATED
ioctfact  pow       2, ioct-8         ; THE 8TH OCTAVE IS IN THE TABLE
ifreq     =         ipch*ioctfact     ; EACH OCTAVE IS A POWER OF TWO
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      p4*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  16    -2 269 287 291 313 336 353 380 392 431 448 469 504 ; the central octave of the mbira of John Kunaka, in Hz

; A SAMPLE ARPEGGIO
; ins  strt  dur    amp  pch
i 201  0     0.75   .4   8.00
i 201  0.5   0.75   .4   8.03
i 201  1     0.75   .4   8.07
i 201  1.5   0.75   .4   9.00

; THE SEVEN PITCHES OF THE MBIRA
; ins  strt  dur    amp  pch
i 201  2.5   0.525  .4   8.00
i 201  2.85  0.525  .4   8.02
i 201  3.2   0.525  .4   8.03
i 201  3.55  0.525  .4   8.05
i 201  3.9   0.525  .4   8.07
i 201  4.25  0.525  .4   8.08
i 201  4.6   0.525  .4   8.10
i 201  4.95  0.525  .4   9.00
</CsScore>
</CsoundSynthesizer>
