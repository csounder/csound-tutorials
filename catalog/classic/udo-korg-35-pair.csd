<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; udo-korg-35-pair.csd: Two Korg 35 Filters
; Steven Yi. From The Csound Catalog: User-Defined Opcodes. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    k35_lpf, a, akkkk
ain, kcutoff, kQ0, knonlinear, ksaturation xin
kQ        =         kQ0
kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0
kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
klpf2_beta init      -1
khpf1_beta init      -1
kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)
kcf       =         kcutoff
          if (klastcut != kcf) then
; pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.14159265 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)
          endif
          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif
          if ((klastcut != kcf) || (klastQ != kQ)) then
klpf2_beta =         (kK - (kK * kG)) / (1.0 + kg)
khpf1_beta =         -1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif
klastcut  =         kcf
klastQ    =         kQ
          while (kindx < ksmps) do
ksig      =         ain[kindx]
; ; lpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1
ku        =         kalpha * (klp1 + kS35)
          if (knonlinear == 1) then
ku        =         tanh(ku * ksaturation)
          endif
; ; lpf2
kv2       =         (ku - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
ky        =         kK * klp2
; ; hpf1
kv3       =         (ky - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3
khp1      =         ky - klp3
kS35      =         (klpf2_beta * kz2) + (khpf1_beta * kz3)
kout      =         (kK > 0) ? (ky / kK) : ky
aout[kindx] =         kout
kindx     +=        1
          od
          xout      aout
          endop
          opcode    k35_hpf, a, akkkk
ain, kcutoff, kQ0, knonlinear, ksaturation xin
kQ        =         kQ0
kz1       init      0
kz2       init      0
kz3       init      0
kv1       init      0
kv2       init      0
kv3       init      0
aout      init      0
kg        init      0
kG        init      0
kK        init      0
klastcut  init      -1
klastQ    init      -1
kS35      init      0
kalpha    init      -1
khpf2_beta init      -1
klpf1_beta init      -1
kindx     =         0
kQ        =         limit(kQ, 1.0, 10.0)
kcf       =         kcutoff
          if (klastcut != kcf) then
; pre-warp the cutoff- these are bilinear-transform filters
kwd       =         2 * 3.14159265 * kcf
iT        =         1/sr
kwa       =         (2/iT) * tan(kwd * iT/2)
kg        =         kwa * iT/2
kG        =         kg / (1 + kg)
          endif
          if (klastQ != kQ) then
kK        =         0.01 + ((2.0 -  0.01) * (kQ / 10.0))
          endif
          if ((klastcut != kcf) || (klastQ != kQ)) then
khpf2_beta =         -kG / (1.0 + kg)
klpf1_beta =         1.0 / (1.0 + kg)
kalpha    =         1.0 / (1.0 - (kK * kG) + (kK * kG * kG))
          endif
klastcut  =         kcf
klastQ    =         kQ
          while (kindx < ksmps) do
ksig      =         ain[kindx]
; ; hpf1
kv1       =         (ksig - kz1) * kG
klp1      =         kv1 + kz1
kz1       =         klp1 + kv1
ky1       =         ksig - klp1
ku        =         kalpha * (ky1 + kS35)
ky        =         kK * ku
          if (knonlinear == 1) then
ky        =         tanh(ky * ksaturation)
          endif
; ; hpf2
kv2       =         (ky - kz2) * kG
klp2      =         kv2 + kz2
kz2       =         klp2 + kv2
khp2      =         ky - klp2
; ; lpf1
kv3       =         (khp2 - kz3) * kG
klp3      =         kv3 + kz3
kz3       =         klp3 + kv3
kS35      =         (khpf2_beta * kz2) + (klpf1_beta * kz3)
kout      =         (kK > 0) ? (ky / kK) : ky
aout[kindx] =         kout
kindx     +=        1
          od
          xout      aout
          endop

          instr     1
kLow      init      1800                        ; Low-pass cutoff, 60 to 14000
kLowQ     init      6                           ; Low-pass resonance, 1 to 10
kHigh     init      120                         ; High-pass cutoff, 20 to 4000
kHighQ    init      3                           ; High-pass resonance, 1 to 10
kSat      init      2                           ; Drive, 1 to 8
ain       diskin2   "808loopMono.wav", 1, 0, 1  ; the live input
a1        k35_lpf   ain, kLow, kLowQ, 1, kSat
ahp       k35_hpf   a1, kHigh, kHighQ, 1, kSat
aout      =         ahp*.35
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
