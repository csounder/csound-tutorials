<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-babo.csd: The Ball in the Box
; Nicola Bernardini. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; babo.orc
; Written by Nicola Bernardini
; Initialize the global variables.

; minimal babo instrument
          instr     1
ix        =         p4  ; x position of source
iy        =         p5  ; y position of source
iz        =         p6  ; z position of source
ixsize    =         p7  ; width of the resonator
iysize    =         p8  ; depth of the resonator
izsize    =         p9  ; height of the resonator

ainput    soundin   "dl_break1.aif"

al, ar    babo      ainput*0.7, ix, iy, iz, ixsize, iysize, izsize

          outs      al, ar
          endin

; babo.orc
</CsInstruments>
<CsScore>
; babo.sco
; Written by Nicola Bernardini
; simple babo usage:
; p4 : x position of source
; p5 : y position of source
; p6 : z position of source
; p7     : width  of the resonator
; p8     : depth  of the resonator
; p9 : height of the resonator
i 1 0 10 6 4 3 14.39 11.86 10
; ||||||| ++++++++++++++: optimal room dims according to
; ||||||| Milner and Bernard JASA 85(2), 1989
; +++++++++: source position
e
; babo.sco
</CsScore>
</CsoundSynthesizer>
