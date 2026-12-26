<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-random-bebop.csd: Random Bebop
; Jonathan Bailey. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     blow
kamp      =         10000
kcps      =         cpspch(p4)

; set some default values for my call to the fmrhode instr, copied from ref
kc1       =         6
kc2       =         0
kvdepth   =         0.01
kvrate    =         3
ifn1      =         1
ifn2      =         1
ifn3      =         1
ifn4      =         2
ivfn      =         1

anote     fmrhode   kamp, kcps, kc1, kc2, kvdepth, kvrate, ifn1, ifn2, ifn3, ifn4, ivfn
          outall    anote/14895

          endin

; just loop a randomly played bebop scale at a given tempo
          instr     randbop

kkey      init      1    ; key, 0 to 11: C | Db | D | Eb | E | F | Gb | G | Ab | A | Bb | B
ktempo    init      220  ; bpm

kcount    init      0

; convert key to an actual note value at initialization
kstep     =         (kkey-1)/100
knote     =         8.00+kstep

; figure out how long each note should last based on tempo
kdur      =         60/ktempo

; figure out how many control cycles should loop between notes
kcycles   =         kr*kdur

          if (kcount > kcycles) then
; pick a random note to play from my scale
kindex    rand      int(7)
koffset   table     abs(kindex), 2
kpch      =         knote+koffset

          event     "i", "blow", 0, kdur, kpch
kcount    =         0
          else
kcount    =         kcount + 1
          endif

          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1  ; Sine
f 2 0 8 -2 .02 .04 .05 .07 .09 .10 .11 .12  ; table of offsets from "do" for bebop scale

i "randbop" 0 20
e
</CsScore>
</CsoundSynthesizer>
