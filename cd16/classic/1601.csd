<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1601.csd: Binary Code and Gray Code
; Pedro A. G. Batista. From The Csound Book, CD-ROM chapter 16. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   1, 8

          instr     1                 ; COUNTS, WITH ONE TONE FOR EACH BIT
ibin      =         1                 ; [1-4]
igray     =         5                 ; [5-8]
igr       =         p4                ; 0 = BINARY, 1 = GRAY
kcount    line      0, p3, 16
; CONVERT TO BINARY
ksig      =         int(kcount)
kndx      =         0
loop1:
kbit      =         (frac(ksig/2)==0 ? 0 : 1)
          zkw       kbit, ibin+kndx
ksig      =         int(ksig/2)
kndx      =         kndx+1
          if        kndx<4 kgoto loop1
; CONVERT BINARY TO GRAY
kndx      =         3
kbit0     zkr       ibin+kndx
          zkw       kbit0, igray+kndx
loop2:
kndx      =         kndx-1
kbit1     zkr       ibin+kndx
kbit      =         (kbit1==kbit0 ? 0 : 1)
kbit0     =         kbit1
          zkw       kbit, igray+kndx
          if        kndx>0 kgoto loop2
; ONE TONE FOR EACH BIT
k1        zkr       igr*4+1
k2        zkr       igr*4+2
k3        zkr       igr*4+3
k4        zkr       igr*4+4
k1        port      k1, .01
k2        port      k2, .01
k3        port      k3, .01
k4        port      k4, .01
a1        oscili    k1*.12, 880, 1
a2        oscili    k2*.14, 660, 1
a3        oscili    k3*.16, 440, 1
a4        oscili    k4*.2, 220, 1
          outch     1, a1*.3+a2*.7+a3*.4+a4*.6, 2, a1*.7+a2*.3+a3*.6+a4*.4
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1 ; sine wave

; BINARY: AT THE EIGHTH STEP ALL FOUR BITS CHANGE
; ins  strt  dur  gray
i 1    0     8    0

; GRAY: ONLY ONE BIT CHANGES AT A TIME
; ins  strt  dur  gray
i 1    8.5   8    1
</CsScore>
</CsoundSynthesizer>
