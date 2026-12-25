<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-deep-phaser-order.csd: Phaser That Never Turns Back
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    rescalek, k, kkkkk
kval, koldmin, koldmax, knewmin, knewmax xin

koldrange =         koldmax - koldmin
knewrange =         knewmax - knewmin
koldsize  =         kval - koldmin

          xout      (knewrange / koldrange) * koldsize + knewmin
          endop

          opcode    curvek, k, kk
kval, kpower0 xin
kpower    =         kpower0

          if (kpower == 1) then
kpower    =         1
          elseif (kpower == 0.5) then
kpower    =         1
          elseif kpower > 0.5 then
kpower    =         rescalek(kpower, 0.5, 1.0, 1, 3.5)
          else
kpower    =         kpower * 2
          endif

kresult   pow       kval, kpower

          xout      kresult
          endop

; a barberpole version of deepphas1 (i.e. doesn't change direction)
          opcode    deepphas2, a, akik
asource0, kspd, iord, kfdbk xin
asource   =         asource0
gihalfsine ftgenonce 0, 0, 4097, 19, .5, 1, 0, 0  ; Half Sine
aexp, asaw1 ephasor   kspd, 0.5
ksaw1     =         k(asaw1)
ksaw3     wrap      ksaw1 - 0.5, 0, 1
ksaw1     curvek    ksaw1, 0.83
ksaw3     curvek    ksaw3, 0.83
asin1     oscili    1, kspd, gihalfsine, 0        ; 1/2 Sine 0 degrees
asin3     oscili    1, kspd, gihalfsine, .5       ; 1/2 Sine 180 degrees

asource   *=        0.6
aouta     phaser1   asource, ksaw1 * 5500 + 30, iord, kfdbk
aoutc     phaser1   asource, ksaw3 * 5500 + 30, iord, kfdbk
aout      maca      aouta, asin1, aoutc, asin3
          xout      aout
          endop

          instr     1
kspd      init      0.15                          ; Speed (Hz), -2 to 2
kord      init      8                             ; Filter stages (read when the note starts), 2 to 20
kfdbk     init      0.7                           ; Feedback, 0 to 0.95
ain       diskin2   "celloop1.wav", 1, 0, 1
asig      deepphas2 ain, kspd, i(kord), kfdbk
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
