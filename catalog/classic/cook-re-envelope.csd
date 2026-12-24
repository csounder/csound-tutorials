<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-re-envelope.csd: A New Envelope for a Recording
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                         ; Replaces natural envelope with new shape
          setksmps  1

ilevl     =         p4                        ; Output level
ishape    =         p5                        ; Envelope shape
inumbr    =         p6                        ; Number of envelope repeats
kenv      init      0                         ; Initialize output
kslope    init      0                         ; Initialize slope

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

kin       downsamp  ain                       ; Convert to kr
kin       mirror    kin, 0, 32767             ; Full wave rectify
          if kin > kenv goto up               ; See if input exceeds output...
kslope    =         kslope + .1               ; Increment slope
kenv      =         kenv - kslope             ; Ramp down
          goto out
up:
kslope    =         0                         ; Reset slope
kenv      =         kin                       ; Ramp up
out:
kenv1     oscili    1, inumbr/p3, ishape      ; Envelope
aout      =         ain*(32767/(kenv < 1 ? 1 : kenv)) ; De-envelope
          outall    (aout*ilevl*kenv1)/36409  ; Re-envelope, level and output

          endin
</CsInstruments>
<CsScore>
f 1 0 1025 7 1 1024 1  ; De-Envelope
f 2 0 1025 7 1 1024 0  ; Linear fade out
f 3 0 1025 7 0 1024 1  ; Linear fade in
f 4 0 1025 7 0 512 1 512 0  ; Linear fade in/out
f 5 0 1025 5 1 1024 .001  ; Exponential fade out
f 6 0 1025 5 .001 1024 1  ; Exponential fade in
f 7 0 1025 5 .001 512 1 512 .001  ; Exponential fade in/out
f 8 0 1025 9 .5 1 0  ; 1/2 Sine
f 9 0 17 21 1  ; Random 1
f 10 0 65 21 1  ; Random 2

;   Strt Leng Levl Shape Repeat
i 1 0.00 1.50 1.00 03    01
i 1 2.00 .    .    02    .
i 1 4.00 .    .    05    08
i 1 6.00 .    .    08    01
i 1 8.00 .    .    09    .
e
</CsScore>
</CsoundSynthesizer>
