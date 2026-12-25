<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-cubic-warmth.csd: Distortion with a Cubic
; Perry Cook. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                  ; Polynominal function distortion

ain       soundin   "sp_hamlet.aif"
ain       =         ain                ; Scale input to +/-1
apoly     =         ain - ain*ain*ain  ; Polynominal function

          outall    apoly*2.25         ; Scale output

          endin
</CsInstruments>
<CsScore>
;    Strt  Leng
i 1 0.00 6
e
</CsScore>
</CsoundSynthesizer>
