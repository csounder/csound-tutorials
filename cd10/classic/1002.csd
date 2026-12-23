<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1002.csd: Hyper-Vectorial Synthesis: Ten Parameters, Nine Breakpoints
; Gabriel Maldonado. From The Csound Book, CD-ROM chapter 10. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1002              ; ONE POINT MOVES THROUGH A SPACE OF TEN DIMENSIONS
kx        linseg    0, 3, 0, 3, 1, 3, 1, 3, .5, 3, 0, 3, 1, p3-18, .5 ; THE MOUSE, LEFT TO RIGHT
ky        linseg    0, 3, 1, 3, 1, 3, 0, 3, .5, 3, .5, 3, 1, p3-18, 0 ; THE MOUSE, BOTTOM TO TOP
          hvs2      kx, ky, 10, 3, 3, 10, 11, 12 ; TEN PARAMETERS, 3 BY 3 BREAKPOINTS
kcar      table     0, 10             ; THE PRESENT VALUE OF EACH PARAMETER
kmod      table     1, 10
kndx      table     2, 10
kbright   table     3, 10
kres      table     4, 10
kvrate    table     5, 10
kvdepth   table     6, 10
kdetune   table     7, 10
knoise    table     8, 10
kwidth    table     9, 10
kvib      oscili    kvdepth, kvrate, 1
kfreq     =         cpspch(p4)*(1+kvib)
a1        foscili   .3, kfreq*(1+kdetune), kcar, kmod, kndx, 1
a2        foscili   .3, kfreq*(1-kdetune), kcar, kmod, kndx, 1
anoise    rand      knoise
a1        moogladder a1+anoise, cpsoct(kbright), kres
a2        moogladder a2-anoise, cpsoct(kbright), kres
kenv      linseg    0, .2, p5, p3-1.2, p5, 1, 0
amid      =         (a1+a2)*.5
          outch     1, (amid+(a1-amid)*kwidth)*kenv, 2, (amid+(a2-amid)*kwidth)*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  8192  10 1                                                                       ; sine wave
f10  0  16    -2 0                                                                       ; the present sonic configuration
f11  0  16    -2 0 1 2 3 4 5 6 7 8                                                       ; which snapshot stands at each point of the grid
f12  0  128   -2 1 1 0.5 8 0.1 4 0.002 0.001 0 0.2 1 2 3 10 0.2 5 0.004 0.004 0 0.5 1 1.41 6 11 0.1 0.5 0.01 0.01 0.02 0.9 1 3 1.5 9 0.6 6 0.006 0.003 0 0.4 1 0.5 2 9.5 0.3 5 0.003 0.006 0.01 0.7 2 3.5 4 12 0.1 8 0.02 0.002 0.05 1 1 7 0.3 10 0.7 3 0.001 0.008 0 0.6 0.5 1 8 8.5 0.75 1 0.03 0.015 0.03 0.8 3 1.01 10 12.5 0.2 12 0.05 0.03 0.2 1 ; nine snapshots of ten parameters

; ins   strt  dur  pch   amp
i 1002  0     22   6.00  1
i 1002  0     22   7.07  .7
i 1002  0     22   8.04  .5
</CsScore>
</CsoundSynthesizer>
