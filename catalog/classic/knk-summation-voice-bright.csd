<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-summation-voice-bright.csd: Discrete Summation Voice, Brighter
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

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

gi_sine   ftgen     0, 0, 16384, 10, 1

          opcode    dfmb, a, kkk
kamp, kcps, kmod0 xin
kmod      =         kmod0
kmod      limit     kmod, 0, 1.25
k1        =         kmod*0.78
ksq       =         k1*k1
kmp       =         -2*k1
k2        =         1+ksq
knh       =         ceil((curvek(kmod, 0.9) * 10) + 1)
a2        buzz      kmp, kcps, knh, gi_sine, -1
a2        buthp     a2, 20

a3        =         a2+k2
k3        =         sqrt((1-ksq)/(1+ksq))  ; AMP NORM. FUNC.
a1        oscili    k3, kcps               ; , gi_sine, -1
a3        =         a1/a3
kshifter  rspline   -1 * kmod, kmod, (kmod + 1)*3, (kmod + 1) * 7
a3        pdclip    a3, k1*0.8, limit:k(kshifter, -1, 1), 1, 0.8
asig      =         kamp*a3
asig      dcblock2  asig
          xout      asig
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kmod      init      0.7                    ; Modulation, 0 to 1.25
ksend     init      0.15                   ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      dfmb      kenv, kcps, kmod
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                     ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.5  55 90
i 1  0.5 0.5  60 75
i 1  1   0.5  64 85
i 1  1.5 1.4  67 80
i 1  3   0.4  64 100
i 1  3.5 2    67 90
i 1  6   3    48 75
i 1  6   3    60 85
i 1  6   3    64 80
i 1  6   3    67 100
i 99 0   11.5
e
</CsScore>
</CsoundSynthesizer>
