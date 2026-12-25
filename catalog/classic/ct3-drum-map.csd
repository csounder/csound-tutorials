<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-drum-map.csd: One Instrument, a Whole Kit
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ginsr     =         44100
gisize32  =         ginsr/32768
gisize65  =         ginsr/65536

          instr     1
ivl       =         p5                     ; GET VELOCITY
imod      =         0
irel      =         .2
inn       =         p4                     ; FIND WHICH DRUM
          if inn == 45 igoto tbd
          if inn == 52 igoto lsd
          if inn == 57 igoto hhc
          if inn == 59 igoto hho
          if inn == 61 igoto lcr
          if inn == 62 igoto rdb
          if inn == 66 igoto hcr
          if inn == 86 igoto lbk
          if inn == 88 igoto hbk
          if inn == 43 igoto htm
          if inn == 42 igoto mtm
          if inn == 41 igoto ltm
          if inn == 40 igoto ftm

          igoto oops

tbd:
ift       =         101
          igoto kstuff
lsd:
ift       =         102
          igoto kstuff
hhc:
ift       =         103
          igoto kstuff
hho:
ift       =         104
          igoto kstuff
lcr:
ift       =         105
irel      =         .4
          igoto kstuff
hcr:
ift       =         105
imod      =         .4
irel      =         .5
          igoto kstuff
hbk:
ift       =         108
          igoto kstuff
lbk:
ift       =         108
imod      =         -.4
          igoto kstuff
htm:
ift       =         109
          igoto kstuff
mtm:
ift       =         109
imod      =         -.2
          igoto kstuff
ltm:
ift       =         109
imod      =         -.4
          igoto kstuff
ftm:
ift       =         109
imod      =         -.6
          igoto kstuff
rdb:
ift       =         110
irel      =         .5
          igoto kstuff
oops:                                      ; DUMMY FTABLE FOR WRONG NOTE
ift       =         101
irel      =         .1
          igoto kstuff

kstuff:
kgate     linenr    ivl/127, 0, irel, .01  ; gate
asig      oscil     30000, gisize32 + imod, ift
          outall    (asig * kgate)/45511
          endin
</CsInstruments>
<CsScore>
f 101 0 32768 1 "syTightBD" 0 4 1
f 102 0 32768 1 "syLightSD" 0 4 1
f 103 0 32768 1 "syHHclosed" 0 4 1
f 104 0 32768 1 "syHHopen" 0 4 1
f 105 0 32768 1 "syCrash" 0 4 1
f 108 0 32768 1 "syBlock" 0 4 1
f 109 0 32768 1 "syTom" 0 4 1
f 110 0 32768 1 "syRideWet" 0 4 1
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0    .4  45 110
i 1 0    .2  57 80
i 1 .25  .2  57 60
i 1 .5   .4  52 105
i 1 .5   .2  57 80
i 1 .75  .3  59 75
i 1 1    .4  45 110
i 1 1    .2  57 80
i 1 1.25 .4  45 90
i 1 1.5  .4  52 105
i 1 1.75 .2  57 70
i 1 2    .4  45 110
i 1 2    .2  57 80
i 1 2.25 .2  57 60
i 1 2.5  .4  52 105
i 1 2.75 .3  59 75
i 1 3    .3  43 100
i 1 3.25 .3  42 100
i 1 3.5  .3  41 105
i 1 3.75 .4  40 110
i 1 4    .4  45 115
i 1 4    1.5 61 100
i 1 4.5  .8  62 90
i 1 5    .8  66 90
i 1 5.5  .3  86 90
i 1 5.75 .3  88 90
i 1 6    1.5 61 110
e
</CsScore>
</CsoundSynthesizer>
