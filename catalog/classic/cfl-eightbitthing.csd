<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-eightbitthing.csd: Eight Bit Thing
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

          instr     1
          setksmps  1
kt        init      0
av        init      0

ksel      init      0
ksel_     init      0  ; select, 0 to 1
ksel      =         ksel_
ksel      scale     ksel, 9, 0
ksel      =         int(ksel)

          if ksel == 0 then
apattern  =         kt*((kt>>12|kt>>8)&63&kt>>4)
          elseif ksel == 1 then
apattern  =         ((-kt&4095)*(255*kt*(kt&kt>>13))>>12)+(127&kt*(234&kt>>8&kt>>3)>>(3&kt>>14))
          elseif ksel == 2 then
apattern  =         (kt*(kt>>5|kt>>8))>>(kt>>16)
          elseif ksel == 3 then
apattern  =         kt*((kt>>9|kt>>13)&25&kt>>6)
          elseif ksel == 4 then
apattern  =         kt*(kt>>11&kt>>8&123&kt>>3)
          elseif ksel == 5 then
apattern  =         kt*(kt>>((kt>>9|kt>>8))&63&kt>>4)
          elseif ksel == 6 then
apattern  =         (kt>>6|kt|kt>>(kt>>16))*10+((kt>>11)&7)
          elseif ksel == 7 then
apattern  =         (av>>1)+(av>>4)+kt*(((kt>>16)|(kt>>6))&(69&(kt>>9)))
          elseif ksel == 8 then
apattern  =         kt*5&(kt>>7)|kt*3&(kt*4>>10)
          elseif ksel == 9 then
apattern  =         (kt>>7|kt|kt>>6)*10+4*(kt&kt>>13|kt>>6)
          endif

av        =         (apattern) & 255
asrc      =         (av << 7)/32768
aflt      butlp     asrc, 3500
asig      dcblock   aflt

kspeed_   init      0  ; speed, 0 to 1
kspeed    =         kspeed_
kspeed    scale     kspeed, 30000, 3000

ispeed    =         p4
ispeed    =         (ispeed - 48) /12
ispeed    =         ispeed * 27000 + 3000

ktrig     metro     kspeed
          if ktrig == 1 then
kt        =         kt+1
          endif

          outs      asig*.23, asig*.23

          endin
</CsInstruments>
<CsScore>
; i1 0 36000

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
e
</CsScore>
</CsoundSynthesizer>
