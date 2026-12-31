<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-suboctave.csd: Four Octaves Below
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                      ; 4 Sub Octaves (Sub harmonics) Based on an orc by Paul M Winkler
          setksmps  1

ilevl     =         p4*32767               ; Output level
ioct1     =         p5                     ; Octave 1 level
ioct2     =         p6                     ; Octave 2 level
ioct3     =         p7                     ; Octave 3 level
ioct4     =         p8                     ; Octave 4 level
imix      =         p9                     ; Mix: 0=Input 1=Octaves
inorm     =         1/(p5 + p6 + p7 + p8)  ; Normalizing factor
kcount    init      0                      ; Initialize counter
kloop     init      0                      ; Initialize loop

ain       soundin   "pluckbas.aif"
ain       =         ain*32768

kin       downsamp  ain                    ; Convert to kr
ktrig     trigger   kin, 0, 0              ; Detect zero crossings
          if ktrig == 0 goto output        ; Do nothing if no zero cross
kcount    =         kcount + 1             ; Increment counter
kloop     wrap      kcount, 0, 16          ; Wrap counter at 16
step01:
          if kloop != 01 goto step02       ; If count is not 1 skip to 2
aoct1     =         -1                     ; Set bit 1
aoct2     =         -1                     ; Set bit 2
aoct3     =         -1                     ; Set bit 3
aoct4     =         -1                     ; Set bit 4
          goto output                      ; Goto output
step02:
          if kloop != 02 goto step03
aoct1     =         +1
aoct2     =         -1
aoct3     =         -1
aoct4     =         -1
          goto output
step03:
          if kloop != 03 goto step04
aoct1     =         -1
aoct2     =         +1
aoct3     =         -1
aoct4     =         -1
          goto output
step04:
          if kloop != 04 goto step05
aoct1     =         +1
aoct2     =         +1
aoct3     =         -1
aoct4     =         -1
          goto output
step05:
          if kloop != 05 goto step06
aoct1     =         -1
aoct2     =         -1
aoct3     =         +1
aoct4     =         -1
          goto output
step06:
          if kloop != 06 goto step07
aoct1     =         +1
aoct2     =         -1
aoct3     =         +1
aoct4     =         -1
          goto output
step07:
          if kloop != 07 goto step08
aoct1     =         -1
aoct2     =         +1
aoct3     =         +1
aoct4     =         -1
          goto output
step08:
          if kloop != 08 goto step09
aoct1     =         +1
aoct2     =         +1
aoct3     =         +1
aoct4     =         -1
          goto output
step09:
          if kloop != 09 goto step10
aoct1     =         -1
aoct2     =         -1
aoct3     =         -1
aoct4     =         +1
          goto output
step10:
          if kloop != 10 goto step11
aoct1     =         +1
aoct2     =         -1
aoct3     =         -1
aoct4     =         +1
          goto output
step11:
          if kloop != 11 goto step12
aoct1     =         -1
aoct2     =         +1
aoct3     =         -1
aoct4     =         +1
          goto output
step12:
          if kloop != 12 goto step13
aoct1     =         +1
aoct2     =         +1
aoct3     =         -1
aoct4     =         +1
          goto output
step13:
          if kloop != 13 goto step14
aoct1     =         -1
aoct2     =         -1
aoct3     =         +1
aoct4     =         +1
          goto output
step14:
          if kloop != 14 goto step15
aoct1     =         +1
aoct2     =         -1
aoct3     =         +1
aoct4     =         +1
          goto output
step15:
          if kloop != 15 goto step16
aoct1     =         -1
aoct2     =         +1
aoct3     =         +1
aoct4     =         +1
          goto output
step16:
aoct1     =         +1
aoct2     =         +1
aoct3     =         +1
aoct4     =         +1
output:
aoct1     =         aoct1*ioct1            ; -1 octave level
aoct2     =         aoct2*ioct2            ; -2 octave level
aoct3     =         aoct3*ioct3            ; -3 octave level
aoct4     =         aoct4*ioct4            ; -4 octave level
aocts     sum       aoct1, aoct2, aoct3, aoct4 ; Sum octaves
aocts     =         aocts*inorm            ; Normalize
aout      =         aocts*imix + ain/32767*(1 - imix) ; Mix input and octaves
          outall ((aout*ilevl)/32768)*0.462     ; Level and output

          endin
</CsInstruments>
<CsScore>
;   Strt Leng Levl Oct1 Oct2 Oct3 Oct4 Balance
i 1 0.00 1.50 1.00 1.00 0.00 0.00 0.00 0.50
i 1 2.00 .    .    0.00 1.00 .    1.00 1.00
i 1 4.00 .    .    0.25 0.50 0.75 .    .
e
</CsScore>
</CsoundSynthesizer>
