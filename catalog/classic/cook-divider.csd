<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-divider.csd: Every Second Cycle Upside Down
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1               ; Inverts waveform between alternate zero crossings
          setksmps  1

ilevl     =         p4              ; Output level
imix      =         p5              ; Mix: 0=Dry 1=Inverted
kcount    init      1               ; Initialize counter

ain       soundin   "dl_break1.aif"
kgate1    init      1
kin       downsamp  ain

ktrig     trigger   kin, 0, 0       ; Detect alternate zero crossings
          if ktrig = 0 goto out     ; If no zero cross, skip to output
          if kcount = 1 goto step2  ; Flip count 1/2
kgate1    =         1               ; Set gate to 1
kcount    =         1               ; Set count to 1...
          goto out                  ; ...then go to output
step2:
kgate1    =         -1              ; Set gate to -1
kcount    =         2               ; Set count to 2
out:                                ; Output section
aout      =         ain*(1 - imix) + ain*kgate1*imix ; Gate input signals to splice
          outall    aout*ilevl      ; Level and output

          endin
</CsInstruments>
<CsScore>
; Mix: 0=Dry 1=Inverted

;   Strt Leng Levl Mix
i 1 0.00 1.50 1.00 0.50
i 1 2.00 .    .    1.00
e
</CsScore>
</CsoundSynthesizer>
