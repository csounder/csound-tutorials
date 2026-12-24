<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-bt-expo-pan.csd: Clicks That Bounce
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     1

itempo    =         100
iquarter  =         60/itempo
icurvetype =         p6
instrnumber =         p7
; start  dur type   end
kexptrp   transeg   iquarter*cpspch(p8), p3, icurvetype, iquarter*p9
kclock    lfo       1, kexptrp, 3
kpan      lfo       1, kexptrp*.5, 3
ktrigger  trigger   kclock, 0, 0  ; sends trigger when crosses treshold
; trig   min maxnumb  instru  when dur  pan
          schedkwhen ktrigger, 0, 1000, instrnumber, 0, .7, kpan
          endin

          instr     2
kpanl     =         p4
kpanr     =         p4*(-1)+1
ampulse   mpulse    .916, 0

          outs      ampulse*kpanl, ampulse*kpanr
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1

t 0 100

i 1 0 6 1 1 0 2 9.00 1

i 1 + . 1 1 >   2 8.00 1
i 1 + . 1 1 .   2 7.00 1
i 1 + . 1 1 .   2 9.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 10  2 8.00 1
i 1 + . 1 1 >   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 .   2 8.00 1
i 1 + . 1 1 -10 2 8.00 1

e
</CsScore>
</CsoundSynthesizer>
