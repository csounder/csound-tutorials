<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-eightbitglitchbox.csd: Eight Bit Glitch Box
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; ; pattern discovered by viznut

          instr     1
          setksmps  1

kt        init      0
kval      init      0
kphase    init      1

kparam1   init      7   ; Param 1, 0 to 255
kparam2   init      2   ; Param 2, 0 to 255
kparam3   init      23  ; Param 3, 0 to 255
kparam4   init      9   ; Param 4, 0 to 255
kSelector init      1   ; Selector, 1 to 9

; kval = (kt*((kt>>7|kt>>2)&23&kt>>9)) & 255

          if kphase >= 1 then
kphase    =         kphase-1
          if (kSelector == 1) then
kval      =         (kt*((kt>>kparam1|kt>>kparam2)&kparam3&kt>>kparam4)) & 255
          elseif (kSelector == 2) then
kval      =         kt*((kt>>kparam1|kt>>kparam2)&kparam3&kt>>kparam4) & 255
          elseif (kSelector == 3) then
kval      =         kt*(kt>>kparam1&kt>>kparam2&kparam3&kt>>kparam4) & 255
          elseif (kSelector == 4) then
kval      =         kt*(kt>>((kt>>kparam1|kt>>kparam2))&kparam3&kt>>kparam4) & 255
          elseif (kSelector == 5) then
kval      =         (kt>>kparam1|kt|kt>>(kt>>kparam2))*kparam3+((kt>>kparam4)&7) & 255
          elseif (kSelector == 6) then
kval      =         (kval>>kparam1)+(kval>>kparam2)+kt*(((kt>>kparam3)|(kt>>kparam4))&(69&(kt>>9))) & 255
          elseif (kSelector == 7) then
kval      =         kt*(kt>>((kt>>kparam1|kt>>kparam2))&kparam3&kt>>kparam4) & 255
          elseif (kSelector == 8) then
kval      =         kt*kparam1&(kt>>kparam2)|kt*kparam3&(kt*kparam4>>10) & 255
          elseif (kSelector == 9) then
kval      =         (kt>>kparam1|kt|kt>>kparam2)*10+4*(kt&kt>>kparam3|kt>>kparam4) & 255
          endif

kt        =         kt+1
          endif
kphase    =         kphase+7350/sr
asrc      =         (kval << 7)/32768
aflt      butlp     asrc, 3500
aout      dcblock   aflt

          outs      aout*0.7, aout*0.7

          endin
</CsInstruments>
<CsScore>
i 1 0 40
</CsScore>
</CsoundSynthesizer>
