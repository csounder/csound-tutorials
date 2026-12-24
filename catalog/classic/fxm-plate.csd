<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-plate.csd: Plate Reverb
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Note: this example is heavy on CPU
          instr     1999  ; the end
          event_i   "e", 0, 12
          endin

          instr     1

ab        diskin2   "dl_break0.aif", 1
al, ar    platerev  1, 2, p4, 0.73, 1.0, 5.0, 0.001, ab, ab
          outs      al*.25, ar*.25

          endin
</CsInstruments>
<CsScore>
i 1999 0 12  ; stops after 12 seconds
f 1 0 8 -2 0.3 0.3875 0.39274 0.32 0.85714 0.78548
f 2 0 8 -2 0.2 0.666667 1.57097 0.24 0.75 0.78548
i 1 0 4 1
i 1 + 4 2
</CsScore>
</CsoundSynthesizer>
