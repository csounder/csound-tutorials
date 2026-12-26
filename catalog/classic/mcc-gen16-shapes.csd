<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen16-shapes.csd: GEN16: One Curve per Segment
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    butlpsr, a, aa            ; butterworth lowpass filter with audio-rate variable cutoff frequency
asig, acf xin
          setksmps  1
kcf       downsamp  acf
asig      butlp     asig, kcf
          xout      asig
          endop

          instr     1
; read in widgets
gkval1    init      0                         ; Set 1: Value, 0 to 1
gkval2    init      1                         ; Set 2: Value, 0 to 1
gkval3    init      0.2                       ; Set 3: Value, 0 to 1
gkval4    init      0                         ; Value 4, 0 to 1

gkdur1    init      80                        ; Set 1: Duration, 1 to 4096
gkdur2    init      1000                      ; Set 2: Duration, 1 to 4096
gkdur3    init      3016                      ; Set 3: Duration, 1 to 4096

gkshp1    init      3                         ; Set 1: Shape, -20 to 20
gkshp2    init      -3                        ; Set 2: Shape, -20 to 20
gkshp3    init      1.5                       ; Set 3: Shape, -20 to 20

; if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
ktrig     changed   gkval1, gkval2, gkval3, gkval4, gkdur1, gkdur2, gkdur3, gkshp1, gkshp2, gkshp3
          schedkwhen ktrig, 0, 0, 2, 0, 0.01  ; call instrument 2 to update tables and some widgets

kspeed    init      0.5                       ; Speed, 0.25 to 8
aphs      phasor    kspeed
aamp      tablei    aphs, 1, 1
kphs      downsamp  aphs
; chnset kphs,"table"
kamp      init      0.5                       ; Level, 0 to 1
kfreq     init      300                       ; Frequency, 50 to 5000
asig      vco2      kamp, kfreq
acf       =         cpsoct((aamp*5)+7)
asig      butlpsr   asig, acf
asig      =         asig * aamp

          outs      asig, asig
          endin

          instr     2
; Update function table
          if (i(gkdur1)+i(gkdur2)+i(gkdur3))>4096 then
idur1     =         i(gkdur1)* (4096/(i(gkdur1)+i(gkdur2)+i(gkdur3)))
idur2     =         i(gkdur2)* (4096/(i(gkdur1)+i(gkdur2)+i(gkdur3)))
idur3     =         i(gkdur3)* (4096/(i(gkdur1)+i(gkdur2)+i(gkdur3)))
          else
idur1     =         i(gkdur1)
idur2     =         i(gkdur2)
idur3     =         i(gkdur3)
          endif
gi1       ftgen     1, 0, 4096, -16, i(gkval1), idur1, i(gkshp1), i(gkval2), idur2, i(gkshp2), i(gkval3), idur3, i(gkshp3), i(gkval4)
          chnset    "tablenumber(1)", "table" ; update table display
          endin
</CsInstruments>
<CsScore>
; create the function table
f 1 0 4096 -16 1 0 0
; play instrument 1 for 1 hour
i 1 0 36
</CsScore>
</CsoundSynthesizer>
