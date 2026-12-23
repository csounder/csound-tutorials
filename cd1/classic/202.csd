<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 202.csd: A Tuning Table for the Gamelan
; Bill Alves. From The Csound Book, CD-ROM chapter 1. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     202               ; TUNING FROM A TABLE OF SEVERAL OCTAVES
ioct      =         int(p5)           ; THE OCTAVE
ipchclass =         100*frac(p5)      ; THE PITCH CLASS NUMBER
ilookup   =         12*(ioct-6)+ipchclass ; OCTAVES BELOW 6 ARE NOT VALID
ifreq     table     ilookup+.5, 1
kenv      expseg    .001, .01, 1, p3-.01, .001
asig      vco2      p4*kenv, ifreq, 12
asig      butterlp  asig, ifreq*5
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  64    -2 59 62 62 73 73 80 84 86 93 102 109 110 118 126 128 146 145 159 167 172 189 204 219 220 234 248 257 287 294 321 332 348 381 406 437 439 471 501 519 580 597 641 671 698 778 817 898 886 946 1040 1041 1202 1248 1318 1388 1432 1604 1656 1824 1820 1935 2134 2142 ; the gamelan Kyahi Kanyutmesem, in Hz

; SLENDRO, ON THE BLACK KEYS
; ins  strt  dur  amp  pch
i 202  0     0.6  .4   8.01
i 202  0.4   0.6  .4   8.03
i 202  0.8   0.6  .4   8.06
i 202  1.2   0.6  .4   8.08
i 202  1.6   0.6  .4   8.10
i 202  2     0.6  .4   9.01

; PELOG, ON THE WHITE KEYS
; ins  strt  dur  amp  pch
i 202  3     0.6  .4   8.00
i 202  3.4   0.6  .4   8.02
i 202  3.8   0.6  .4   8.04
i 202  4.2   0.6  .4   8.05
i 202  4.6   0.6  .4   8.07
i 202  5     0.6  .4   8.09
i 202  5.4   0.6  .4   8.11
i 202  5.8   0.6  .4   9.00
</CsScore>
</CsoundSynthesizer>
