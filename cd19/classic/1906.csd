<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1906.csd: LFO Waveforms from Tables
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; AMPLITUDE MODULATION WITH A WAVEFORM FROM A TABLE
iamp      =         .35
ilfoamp   =         .15
kamp      linen     iamp-ilfoamp, p3/3, p3, p3/3
klfofreq  linen     7, .5, p3, .5
klfoamp   linen     ilfoamp, p3/2, p3, p3/2
klfo      oscili    klfoamp, klfofreq, p4
asine     oscili    kamp+klfo, 110, 1
          outall    asine
          endin
</CsInstruments>
<CsScore>
f1   0  65537 10 1                          ; sine wave
f2   0  513   7 0 0 1 256 1 0 -1 256 -1 0 0 ; square wave
f3   0  513   7 0 256 1 0 -1 256 0          ; sawtooth, up
f4   0  513   7 0 256 -1 0 1 256 0          ; sawtooth, down
f5   0  513   7 0 128 1 256 -1 128 0        ; triangle

; ins  strt  dur  lfo
i 1    0     3    1
i 1    3     3    2
i 1    6     3    3
i 1    9     3    4
i 1    12    3    5
</CsScore>
</CsoundSynthesizer>
