<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-schroeder-stereo.csd: Stereo from Mono: Schroeder
; Andrés Cabrera. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    schroeder, aa, ak
ain, kdelay xin

imaxdel   =         30
kdelay    limit     kdelay, 0.001, imaxdel
adelay1   vdelay3   ain, kdelay, imaxdel
adelay2   vdelay3   adelay1, kdelay, imaxdel
aleft     =         -ain + (2 * adelay1) - adelay2
aright    =         ain + (2 * adelay1) + adelay2

          xout      aleft*0.5, aright*0.5
          endop

          instr     1                   ; Inputs and control
gainput   diskin2   "fox.wav", 1, 0, 1  ; the live input
; gainput diskin2 "file.wav", 1
gkon_schroeder init      1              ; on_schroeder, 0 to 1
gkdelay_schroeder init      2.165       ; delay_schroeder, 0.1 to 10
gklevel_schroeder init      0.9         ; level_schroeder, 0 to 1
          endin

          instr     12                  ; Schroeder method
          if gkon_schroeder == 1 then
aout1, aout2 schroeder gainput, gkdelay_schroeder
          else
aout1     =         gainput
aout2     =         gainput
          endif
          outs      (aout1*gklevel_schroeder)*.41, (aout2*gklevel_schroeder)*.41

          endin
</CsInstruments>
<CsScore>
i 1  0 30
i 12 0 30
</CsScore>
</CsoundSynthesizer>
