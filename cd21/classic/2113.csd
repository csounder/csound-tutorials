<CsoundSynthesizer>
<CsOptions>
-odac -d
</CsOptions>
<CsInstruments>
; 2113.csd: From Brass to Clarinet
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 21. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

gisize    =         256               ; NUMBER AND SIZE OF THE TABLES
gifn0     =         301               ; THE FIRST TABLE OF THE SURFACE
          instr     1                 ; SURFACE GENERATOR
p3        =         .01
krow      init      0
; FILL ISIZE TABLES OF SIZE ISIZE TO CREATE THE SURFACE
; GENERATE TABLES TO CONTROL THE STRENGTH OF PARTIALS GENERATED
; STRENGTH FOR BRASS PARTIALS (ALL)
iafno     ftgen     4, 0, gisize, 9, .25, 1, 90
; STRENGTH FOR CLARINET PARTIALS (1, 3, 5, 7)
iafno     ftgen     3, 0, gisize, 9, .25, 1, 0
loop:
irow      =         i(krow)
ip1       tablei    irow, 3
ip2       tablei    irow, 4
iftnum    =         gifn0+i(krow)
iafno     ftgen     iftnum, 0, gisize+1 , 13, 1, 1, 0, .6*ip1+ip2, -.7*ip1, -.8*ip1-.7*ip2, ip1, .8*ip1+.4*ip2, -.6*ip1, -.4*ip1-.1*ip2
krow      =         krow + 1
          if        krow>=gisize goto end
          reinit    loop
end:
          endin

          instr     2                 ; ORBIT AND WAVEFORM GENERATOR
inote     =         cpspch(p4)
iamp      =         .2
; SET AN ASCENDING ORBIT TO INDEX THE SURFACE
kportamento linseg    -1, .1, .1, .1, 0, p3-.2, 0 ; ADD SOME PORTAMENTO TO THE ATTACK
kvibamp   oscil1i   0, .05, p3, 3     ; ADD VIBRATO TO THE CLARINET
kvib      oscili    kvibamp, 5, 1
kamp      linseg    0, .03, 1, p3-1.3, .8, 1, .5, .2, 0
kx        oscili    .5*kamp*(1+kvib), inote*(1+.05*kportamento+.02*kvibamp), 1 ; SINE
ky        expon     .99, p3, .01
; MAP THE ORBIT THROUGH THE SURFACE
; TABLE INDEXES
kfndown   =         int(ky*gisize) + gifn0
kfnup     =         int(1+ky*gisize) + gifn0
kndx      =         kx                ; NORMALIZED 0 TO 1
; TABLE READ
azdown    tableikt  kndx,kfndown, 1, .5, 1
azup      tableikt  kndx,kfnup, 1, .5, 1
; LINEAR INTERPOLATION
ay        upsamp    frac(ky*gisize)
az        =         (1-ay)*azdown + ay*azup
; FINAL OUTPUT & ENDIN
          outall    iamp*az*kamp
          endin
</CsInstruments>
<CsScore>
f1   0  8193  10 1       ; sine wave from -1 to 1, for the index
f2   0  8193  19 1 1 0 1 ; sine wave from 0 to 1, for the table number

; ins  strt  dur
i 1    0     .01
; ins  strt  dur   pch
i 2    0.1   3     7.00
i 2    3.1   0.5   7.03
i 2    3.6   0.5   7.07
i 2    4.1   1     7.11
i 2    5.1   0.25  7.08
i 2    5.1   0.25  7.11
i 2    5.6   3.5   8.00
i 2    0.1   3     7.07
i 2    3.1   0.5   7.11
i 2    3.6   0.5   8.00
i 2    4.1   1.25  8.03
i 2    5.35  3.75  8.07
i 2    5.6   3.5   8.04
</CsScore>
</CsoundSynthesizer>
