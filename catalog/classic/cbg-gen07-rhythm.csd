<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-gen07-rhythm.csd: GEN07 as a Repeating Envelope
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

giTabLen  =         1024

          instr     1
kmode     init      1                                   ; Edit method, 1 to 2: sliders | drawing
          if kmode==1 then

; read in widgets
gkval1    init      0                                   ; Value 1, 0 to 1
gkval2    init      1                                   ; Value 2, 0 to 1
gkval3    init      0                                   ; Value 3, 0 to 1

gkdur1    =         0.2                                 ; Duration 1, 0 to 1
gkdur2    =         0.8                                 ; Duration 2, 0 to 1

gkdur1    *=        giTabLen
gkdur2    *=        giTabLen

; if any of the variables in the input list are changed, a momentary '1' trigger is generated at the output. This trigger is used to update function tables.
ktrig     changed   gkval1, gkval2, gkval3, gkdur1, gkdur2
          if ktrig==1 then
          reinit    UPDATE
          endif
UPDATE:
; Update function table
          if (i(gkdur1)+i(gkdur2))>giTabLen then        ; if sum of segments exceeds table size...
idur1     =         i(gkdur1)* (giTabLen/(i(gkdur1)+i(gkdur2))) ; ...scale segment durations down
idur2     =         i(gkdur2)* (giTabLen/(i(gkdur1)+i(gkdur2)))
irem      =         0                                   ; remainder duration of table
          else                                          ; if sum of segments is less than table size...
idur1     =         i(gkdur1)
idur2     =         i(gkdur2)
irem      =         giTabLen - (i(gkdur1) + i(gkdur2))  ; remainder duration of table
          endif
gi1       ftgen     1, 0, giTabLen, -7, i(gkval1), idur1, i(gkval2), idur2, i(gkval3), irem, 0

          rireturn
          endif

kTestGen  init      1                                   ; Test
kspeed    init      1                                   ; Speed, 0.25 to 8
kamp      init      0.5                                 ; Level, 0 to 1
kfreq     init      500                                 ; Frequency, 50 to 5000
aphasor   phasor    kspeed
aenv      tablei    aphasor, gi1, 1
asig      vco2      0.4*kamp*kTestGen, kfreq, 4, 0.5    ; triangle audio wave
asig      =         asig * aenv                         ;
          outs      asig*4.3, asig*4.3
          endin
</CsInstruments>
<CsScore>
; play instrument 1 for 1 hour
i 1 0 36
</CsScore>
</CsoundSynthesizer>
