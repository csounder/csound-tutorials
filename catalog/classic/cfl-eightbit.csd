<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-eightbit.csd: Eight Bit
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

; ; pattern discovered by viznut

          instr     1
          setksmps  1

kparam1   init      12                  ; Param 1, 0 to 255
kparam2   init      8                   ; Param 2, 0 to 255
kparam3   init      63                  ; Param 3, 0 to 255
kparam4   init      4                   ; Param 4, 0 to 255

kSelector init      0                   ; Selector, 0 to 1

kt        init      0
kval      init      0
kphase    init      1

          if kphase >= 1 then
kphase    =         kphase-1
          if (kSelector == 0) then      ; viznut
kval      =         (kt*((kt>>kparam1|kt>>kparam2)&kparam3&kt>>kparam4)) & 255
          elseif (kSelector == 1) then  ; tejeez
kval      =         (kt*(kt>>kparam1|kt>>kparam2))>>(kt>>kparam3) & 255
          endif

kt        =         kt+1
          endif
kphase    =         kphase+8000/sr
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
