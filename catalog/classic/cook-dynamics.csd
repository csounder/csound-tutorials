<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-dynamics.csd: Dynamics from a Table
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                        ; Dynamics processor
          setksmps  1

ilevl     =         p4                       ; Output level
ishape    =         p5                       ; Level curve
kenv      init      0                        ; Initialize output
kslope    init      0                        ; Initialize slope

ain       soundin   "dl_break1.aif"
ain       =         ain*32768

kin       downsamp  ain                      ; Convert to kr
kin       mirror    kin, 0, 32767            ; Full wave rectify
          if kin > kenv goto up              ; See if input exceeds output...
kslope    =         kslope + .1              ; Increment slope
kenv      =         kenv - kslope            ; Ramp down
          goto out
up:
kslope    =         0                        ; Reset slope
kenv      =         kin                      ; Ramp up
out:
kdyn      tablei    kenv/32767, ishape, 1    ; Waveshape dynamics
aout      =         ain*(32767/(kenv < 1 ? 1 : kenv)) ; Remove dynamics from input
          outall    (aout*kdyn*ilevl)/32768  ; Level, process and output

          endin
</CsInstruments>
<CsScore>
f 1 0 4097 7 0 1024 .5 2048 .95 1024 1  ; Compress - medium
f 2 0 4097 9 .25 1 0  ; Compress - sine curve
f 3 0 4097 7 0 1024 .95 3072 1  ; Compress - severe
f 4 0 4097 7 0 1024 0 0 1 3072 1  ; Gate 1/4
f 5 0 4097 7 0 2048 0 0 1 2048 1  ; Gate 1/2
f 6 0 4097 -7 0 3584 1 512 1  ; Limit 7/8
f 7 0 4097 -7 0 3072 1 1024 1  ; Limit 3/4
f 8 0 4097 7 0 24 .25 1000 .25 3072 1  ; Detail lift
f 9 0 4097 7 0 96 1 4000 0  ; Invert
f 10 0 65 21 1  ; Random
f 11 0 4097 10 0 0 0 0 0 0 1  ; Granular

;   Strt Leng Levl Curve
i 1 0.00 1.47 0.99 03
e
</CsScore>
</CsoundSynthesizer>
