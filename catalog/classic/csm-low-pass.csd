<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-low-pass.csd: COSMO: Low-Pass
; Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Lowpass, a, akkkO
ain, kfco0, kres0, kdist0, kmode xin
kfco      =         kfco0
kres      =         kres0
kdist     =         kdist0
; LPF18
          if kmode == 0 then
; Controller value scalings
kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000
kdist     scale     kdist, 1, 0
kres      scale     kres, 1.25, 0
kfco      port      kfco, 0.1
kres      port      kres, 0.01
kdist     port      kdist, 0.01
aout      lpf18     ain, kfco, kres, kdist
; Moogladder
          elseif kmode == 1 then
; Controller value scalings
kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000
kres      scale     kres, 1.25, 0
kfco      port      kfco, 0.1
kres      port      kres, 0.01
aout      moogladder ain, kfco, kres
; Add some distortion ??
; K35
          elseif kmode == 2 then
; Controller value scalings
kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000
kres      scale     kres, 1.25*10, 0
kdist     scale     kdist, 1*10, 1
kfco      port      kfco, 0.1
kres      port      kres, 0.01
kdist     port      kdist, 0.01
knonlinear =         1
aout      K35_lpf   ain, kfco, kres, knonlinear, kdist
; ZDF
          elseif kmode == 3 then
; Controller value scalings
kfco      expcurve  kfco, 30
kfco      scale     kfco, 19000, 20
kfco      limit     kfco, 20, 19000
kres      scale     kres, 1.25*25, 0.5
kres      port      kres, 0.01
kfco      port      kfco, 0.1
aout      zdf_2pole ain, kfco, kres
; Add some distortion ??
          endif
aout      =         2 * taninv(aout) / 3.1415927  ; limit output
          xout      aout
          endop

          instr     1
kCutoff   init      0.5                           ; Cutoff, 0 to 1
kRes      init      0.5                           ; Resonance, 0 to 0.75
kDist     init      0.3                           ; Distortion, 0 to 1
kMode     init      0                             ; Filter model, 0 to 3: lpf18|Moog ladder|K35|ZDF
ain       diskin2   "808loopMono.wav", 1, 0, 1    ; the live input
aout      Lowpass   ain, kCutoff, kRes, kDist, kMode
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
