<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-crossfade-switch.csd: A Switch without a Click
; Rory Walsh. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Fade IO opcode. Rory Walsh
; Syntax:
; kLeft, kRight fadeIO trigger, kdur, kamp
; trigger:       toggling between 0 and 1 will trigger the fading
; kdur:          duration of the fade in seconds
; kamp:          amp scaling factor (0-1)

          opcode    fadeIO, kk, kkk
          setksmps  1
ksig      init      0
ktrig, kRise0, kamp xin
kRise     =         kRise0
          if(ktrig==1) then
kRise     =         1/kRise              ; set increment size
ksig      =         ksig+(kRise/sr)      ; rise
ksig      =         (ksig>1 ? 1 : ksig)  ; limit
          elseif(ktrig==0) then
kRise     =         1/kRise              ; set increment size
ksig      =         ksig-(kRise/sr)      ; fall
ksig      =         (ksig<0 ? 0 : ksig)  ; limit
          endif
          xout      ksig*kamp, (1-ksig)*kamp
          endop

          instr     1
; different signals
asig1     oscil     .4, 200, 1
asig2     oscil     .4, 300, 1

; create simple trigger mech. Toggles between 0 and 1
ktrig     oscil     1, .3, 2
ktrig     =         round(abs(ktrig))

kleft, kright fadeIO    ktrig, 1, 1
          outs      kleft*asig1, kright*asig2

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 2 2 0 1
i 1 0 16
</CsScore>
</CsoundSynthesizer>
