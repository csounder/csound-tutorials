<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-highpass.csd: COSMO: High-Pass
; Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Highpass - 1 in / 1 out

          opcode    Highpass, a, akkkO
ain, kfco, kres, kdist, kmode xin

; LPF18

          if kmode == 0 then
; Controller value scalings

kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000

kdist     scale     kdist, 1, 0
kres      scale     kres, 1.25, 0

          if 1 == 1 then
Sfco      sprintfk  "HPF Cutoff: %.2f", kfco

Sres      sprintfk  "HPF Reso: %.2f", kres

Sdist     sprintfk  "HPF Dist: %.2f", kdist
          endif

kfco      port      kfco, 0.1
kres      port      kres, 0.01
kdist     port      kdist, 0.01

alowpass  lpf18     ain, kfco, kres, kdist
; Lowpass to highpass
aout      =         ain - alowpass

; Moogladder

          elseif kmode == 1 then

; Controller value scalings

kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000

kres      scale     kres, 1.25*25, 0.5

          if 1 == 1 then
Sres      sprintfk  "HPF Reso: %f", kres
Sfco      sprintfk  "HPF Cutoff: %f", kfco
          endif

kfco      port      kfco, 0.1
kres      port      kres, 0.01

alowpass  moogladder ain, kfco, kres
; Add some distortion ??

; Lowpass to highpass
aout      =         ain - alowpass

; K35

          elseif kmode == 2 then

; Controller value scalings

kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000

kdist     scale     kdist, 1*10, 1
kres      scale     kres, 1.25*10, 0

          if 1 == 1 then
Sfco      sprintfk  "HPF Cutoff: %.2f", kfco

Sres      sprintfk  "HPF Reso: %.2f", kres

Sdist     sprintfk  "HPF Dist: %.2f", kdist
          endif

kfco      port      kfco, 0.1
kres      port      kres, 0.01
kdist     port      kdist, 0.01

knonlinear =         1

aout      K35_hpf   ain, kfco, kres, knonlinear, kdist

; ZDF

          elseif kmode == 3 then

; Controller value scalings

kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000

kres      scale     kres, 1.25*25, 0.5
          if 1 == 1 then
Sres      sprintfk  "HPF Reso: %f", kres
Sfco      sprintfk  "HPF Cutoff: %f", kfco
          endif

kfco      port      kfco, 0.1
kres      port      kres, 0.01

aout      zdf_2pole ain, kfco, kres, 1
; Add some distortion ??

          endif

aout      =         2 * taninv(aout) / 3.1415927  ; limit output

          xout      aout
          endop
; Highpass - 1 in / 2 out

          opcode    Highpass, aa, akkkO
ain, kfco, kres, kdist, kmode xin

aOutL     Highpass  ain, kfco, kres, kdist, kmode
aOutR     Highpass  ain, kfco, kres, kdist, kmode

          xout      aOutL, aOutR

          endop

; Highpass - 2 in / 2 out

          opcode    Highpass, aa, aakkkO
ainL, ainR, kfco, kres, kdist, kmode xin

aOutL     Highpass  ainL, kfco, kres, kdist, kmode
aOutR     Highpass  ainR, kfco, kres, kdist, kmode

          xout      aOutL, aOutR

          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1            ; the live input
aR        =         aL

; Use analog input 0 to control Cut
kCut      init      0.5                           ; Cut, 0 to 1

; Use analog input 1 to control Res
kRes      init      0.5                           ; Resonance, 0 to 1

; Use analog input 2 to control Dist
kDist     init      0.5                           ; Distortion, 0 to 1

; All arguments are normalized (0-1)

; Highpass Arguments: Cutoff_frequency, Resonance, Distortion [, Mode]
; Highpass Defaults:  0.8, 0.3, 0 [, 0]

aL, aR    Highpass  aL, aR, kCut, kRes, kDist, 0

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
