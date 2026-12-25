<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-summation-voice.csd: Discrete Summation Voice
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_cosine ftgen     0, 0, 16384, 11, 1, 1

; buzzy brass sounds
          opcode    dfma, a, kkk
kamp, kcps, kmod0 xin
kmod      =         kmod0

kmod      limit     kmod, 0, 1                                  ; can blow up Csound beyond this.
k1        =         kmod*0.78

ksq       =         k1*k1
kmp       =         -2*k1
k2        =         1+ksq

a2        gbuzz     abs(kmp), kcps, 3, 1, k1*3, gi_cosine, -tival() ;

a2        *=        -1                                          ; for some reason, flipping the signal causes an amp buildup.
; when phase init is skipped.

a3        =         a2+k2                                       ; a3 is high (1.76) but stable
k3        =         sqrt((1-ksq)/(1+ksq))                       ; AMP NORM. FUNC.
a1        oscili    k3, kcps, -1, -tival()                      ; a1 is stable (0.8)

kshifter  rspline   -1 * kmod, kmod, (kmod + 1)*3, (kmod + 1) * 7

a3        pdhalfy   a3, kshifter * 0.8, 0, 1                    ; => this line is fine

a3        =         a1/a3

; a3 *= linseg(-tival(),0.05,1)
asig      =         kamp*a3
          xout      asig
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kmod      init      0.6                                         ; Modulation, 0 to 1
ksend     init      0.15                                        ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      dfma      kenv, kcps, kmod
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                                          ; a hall for all the notes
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
