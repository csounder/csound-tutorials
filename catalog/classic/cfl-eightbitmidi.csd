<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-eightbitmidi.csd: Eight Bit MIDI
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; kr = 1

gkparam1  init      12                   ; Param 1, 0 to 255
gkparam2  init      8                    ; Param 2, 0 to 255
gkparam3  init      63                   ; Param 3, 0 to 255
gkparam4  init      4                    ; Param 4, 0 to 255
gkSelector init      0                   ; Selector, 0 to 1
          seed      0

; ; pattern discovered by viznut

; massign 1, 2

; turnon 1
; instr 1 ; control instrument
; endin

          instr     1
          setksmps  1
ival      =         p4
ival      =         (ival-48) / 12
ival      =         ival * 27000+ 3000

kt        init      0
av        init      0

          if (gkSelector == 0) then      ; viznut
av        =         (kt*((kt>>gkparam1|kt>>gkparam2)&gkparam3&kt>>gkparam4)) & 255
          elseif (gkSelector == 1) then  ; tejeez
av        =         (kt*(kt>>gkparam1|kt>>gkparam2))>>(kt>>gkparam3) & 255
          endif

kclock    metro     limit:i(ival, 1, sr)

asrc      =         (av << 7)/32768
aflt      butlp     asrc, 3500
aout      dcblock   aflt

          if (kclock == 1) then
kt        =         kt+1
          endif

          outs      (aout*0.7)*.61, (aout*0.7)*.61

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
