<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-gen05-curves.csd: GEN05: Exponential Segments
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
kmode     init      1                                 ; Edit method, 1 to 2: sliders | drawing
          if kmode==1 then

; read in widgets
gkval1    init      0                                 ; Value 1, 0 to 1
gkval2    init      1                                 ; Value 2, 0 to 1
gkval3    init      0                                 ; Value 3, 0 to 1

gkdur1    init      0                                 ; Duration 1, 0 to 4096
gkdur2    init      4096                              ; Duration 2, 0 to 4096

gkoffset  init      0.001                             ; Offset, 0.0001 to 0.1

; if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
ktrig     changed   gkval1, gkval2, gkval3, gkdur1, gkdur2, gkoffset
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
; Update function table
          if (i(gkdur1)+i(gkdur2))>4096 then          ; if sum of segments exceeds table size...
idur1     =         i(gkdur1)* (4096/(i(gkdur1)+i(gkdur2))) ; ...scale segment durations down
idur2     =         i(gkdur2)* (4096/(i(gkdur1)+i(gkdur2)))
irem      =         0                                 ; remainder duration of table
          else                                        ; if sum of segments is less than table size...
idur1     =         i(gkdur1)
idur2     =         i(gkdur2)
irem      =         4096 - (i(gkdur1) + i(gkdur2))    ; remainder duration of table
          endif
gi1       ftgen     1, 0, 4096, -5, i(gkval1)+i(gkoffset), idur1, i(gkval2)+i(gkoffset), idur2, i(gkval3)+i(gkoffset), irem, i(gkoffset)
          chnset    "tablenumber(1)", "table"         ; update table display
          rireturn
          endif

kTestGen  init      1                                 ; Test
kspeed    init      1                                 ; Speed, 0.25 to 8
kamp      init      0.5                               ; Level, 0 to 1
kfreq     init      500                               ; Frequency, 50 to 5000
aphasor   phasor    kspeed
aenv      tablei    aphasor, gi1, 1
asig      vco2      0.4*kamp*kTestGen, kfreq, 4, 0.5  ; triangle audio wave
asig      =         asig * (aenv - gkoffset)          ; remove GEN05 offset
          outs      asig*4.3, asig*4.3
          endin
</CsInstruments>
<CsScore>
; create the function table
f 1 0 4096 -16 1 0 0
; play instrument 1 for 1 hour
i 1 0 36
</CsScore>
</CsoundSynthesizer>
