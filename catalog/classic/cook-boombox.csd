<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-boombox.csd: Boom Box: a Bass from an Octave Below
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                     ; Bass enhancer inspired by the dBX120 "Boom Box"
          setksmps  1

ilevl     =         p4*0.28               ; Output level
imix      =         p5                    ; Bass boost mix: 0=Input 1=Bass Boost
kcount    init      0                     ; Initialize count to 0
kloop     init      0                     ; Initialize loop to 0

a1, a2    soundin   "beat1.aif"
ain       =         a1 + a2               ; Sum inputs to mono

abass     butterlp  ain, 100              ; Lowpass filter input
aenv      follow    abass, .025           ; Follow envelope
aenv      butterlp  aenv, 25              ; Smooth envelope
kin       downsamp  abass                 ; Convert input to kr
ktrig     trigger   kin, 0, 0             ; Detect zero crossings
          if ktrig == 0 goto step1        ; If no zero crossing goto step1...
kcount    =         kcount + 1            ; ... otherwise increment count
kloop     wrap      kcount, 0, 4          ; Loop count at 4
step1:                                    ; 1
          if kloop != 1 goto step2        ; If count is not 1 goto step2
adown1    =         1                     ; Set subharmonic 1 to +1
adown2    =         1                     ; Set subharmonic 2 to +1...
          goto output                     ; ... then goto output
step2:
          if kloop != 2 goto step3
adown1    =         -1
adown2    =         1
          goto output
step3:
          if kloop != 3 goto step4
adown1    =         1
adown2    =         -1
          goto output
step4:
adown1    =         -1
adown2    =         -1
output:                                   ; Output
asub      butterlp  adown1 + adown2, 100  ; Lowpass filter subharmonics
          outs1     (a1*(1 - imix) + asub*imix*aenv)*ilevl ; L level, mix and output
          outs2     (a2*(1 - imix) + asub*imix*aenv)*ilevl ; R level, mix and output

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Boost
i 1 0.00 1.50 1.00 0.25
i 1 2.00 .    .    0.50
i 1 4.00 .    .    0.75
i 1 6.00 .    .    1.00
e
</CsScore>
</CsoundSynthesizer>
