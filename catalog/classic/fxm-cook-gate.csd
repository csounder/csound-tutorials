<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-gate.csd: Gate Patterns on a Break
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                         ; Rhythmic Gate / DJ 'Transformer'

ilevl     =         p4                        ; Output level
itabl1    =         p5                        ; Gate pattern table no.
itabl2    =         p6                        ; Gate shape table no.
itime     =         1/p3                      ; Note length

ain       diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1

kind      phasor    itime                     ; 0 to 1 index
kgate1    table     kind, 1, itabl1           ; Read gate pattern
kgate     oscil     kgate1, 16*itime, itabl2  ; Read gate shape
kgate     port      kgate, .0001              ; Slew gate edges
          outall    ain*kgate                 ; Gate output

          endin
</CsInstruments>
<CsScore>
; 16th notes   1  2  3  4  5  6  7  8  9 10 11 12 13 14 15 16
f 1 0 16 2 1 1 0 1 1 0 0 1 0 1 1 0 1 0 1 0  ; GEN2/Gate pattern
f 2 0 16 2 1 0 1 0 0 0 1 0 0 1 0 0 1 0 0 0  ; GEN2/Gate pattern

; Gate shapes
f 10 0 1024 -7 1 1024 1  ; GEN7/00% On
f 11 0 1024 -7 1 512 1 0 0 512 0  ; GEN7/50% On
f 12 0 1024 -7 1 1024 0  ; GEN7/Linear decay
f 13 0 1024 -5 1 1024 .0001  ; GEN5/Exponential decay
f 14 0 1024 -7 0 512 1 512 0  ; GEN7/Linear fade in/out

;   Strt Leng Levl Patt Gate
i 1 0.00 1.47 1.00 2    11
i 1 2.00 .    .    .    13
i 1 4.00 .    .    1    10
e
</CsScore>
</CsoundSynthesizer>
