<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-lauridsen.csd: Stereo from Mono: Lauridsen
; Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    lauridsen, aa, ak
ain, kdelay xin

imaxdel   =         30
kdelay    limit     kdelay, 0.001, imaxdel
adelay1   vdelay3   ain, kdelay, imaxdel
aleft     =         -ain + adelay1
aright    =         ain + adelay1

          xout      aleft*0.5, aright*0.5
          endop

          instr     1                   ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1  ; the live input
; gainput diskin2 "file.wav", 1
gkon_lauridsen init      1              ; on_lauridsen, 0 to 1
gkdelay_lauridsen init      2.16        ; delay_lauridsen, 0.1 to 18
gklevel_lauridsen init      0.97        ; level_lauridsen, 0 to 1
          endin

          instr     11                  ; Lauridsen method
          if gkon_lauridsen == 1 then
aout1, aout2 lauridsen gainput, gkdelay_lauridsen
          else
aout1     =         gainput
aout2     =         gainput
          endif
          outs      aout1*gklevel_lauridsen, aout2*gklevel_lauridsen
          endin
</CsInstruments>
<CsScore>
i 1  0 30
i 11 0 30
</CsScore>
</CsoundSynthesizer>
