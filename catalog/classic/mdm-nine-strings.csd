<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-nine-strings.csd: Nine Strings for One Key
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvb     init      0

          instr     1         ; Pluck9

icps      =         cpsmidinn(p4)
iamp      =         .244*p5/127
kvol      init      0.787402  ; controller 7, 0 to 1
kcps      init      0         ; controller 73, 0 to 40
a1        pluck     iamp, icps, icps*1.1, 0, 1
a2        pluck     iamp, (icps*1.01)+kcps, icps, 0, 1
a3        pluck     iamp, (icps*.989)-kcps, icps, 0, 1
a4        pluck     iamp, icps*.99, icps*.95, 0, 1
a5        pluck     iamp, (icps*2.01)+kcps, icps*.99, 0, 1
a6        pluck     iamp, (icps*1.99)-kcps, icps*.98, 0, 1
a7        pluck     iamp, icps*.501, icps*.495, 0, 1
a8        pluck     iamp, (icps*2.1)+kcps, icps*1.99, 0, 1
a9        pluck     iamp, (icps*3.89)-kcps, icps*1.98, 0, 1
amix      =         a1 + (a2*.78) + (a3*.67) + a4 + (a5*.79) + (a6*.83) + a7 + a8 *.6 + a9 * .57
kenv      madsr     .1, .01, .8, 2
amix      =         amix*kenv*kvol
garvb     =         garvb+amix*.23
          outs      amix, amix

          endin

          instr     2         ; Reverb

arev      nreverb   garvb, 2.1, .01
          outs      arev, arev
garvb     =         0

          endin
</CsInstruments>
<CsScore>
i 2 0 14

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
