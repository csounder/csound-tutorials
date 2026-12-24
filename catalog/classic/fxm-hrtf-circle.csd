<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-hrtf-circle.csd: Drums around Your Head
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; hrtfer.orc
; Initialize the global variables.

          instr     1
kaz       linseg    0, p3, -360  ; move the sound in circle
kel       linseg    -40, p3, 45  ; around the listener, changing
; elevation as its turning
asrc      diskin2   "dl_break8.aif", 1, 0, 1
asrc      =         asrc*32768
aleft, aright hrtfer    asrc, kaz, kel, "HRTFcompact"
aleftscale =         aleft * 200
arightscale =         aright * 200

          outs      aleftscale/63015, arightscale/63015
          endin

; hrtfer.orc
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
