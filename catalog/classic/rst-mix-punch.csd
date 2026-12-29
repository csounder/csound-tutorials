<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mix-punch.csd: Punch and Tail
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Punch and Tail
; made for this library by Dr.B & Dr.C, December 2026
; Two ears listen to the same sound, and one of them is slow. When the quick one hears more than the slow one,
; something is beginning. When it hears less, something is dying away. Each moment gets a gain of its own.

          opcode    Ears, kk, aa  ; a quick ear and a slow ear
a1, a2    xin
kpeak     max_k     max(abs(a1), abs(a2)), 1, 1
kfast     init      0
kslow     init      0
ktail     init      0
kfast     =         kpeak + (kfast - kpeak) * exp(-ksmps / (sr * (kpeak > kfast ? .001 : .03)))
kslow     =         kpeak + (kslow - kpeak) * exp(-ksmps / (sr * (kpeak > kslow ? .03 : .03)))
ktail     =         kpeak + (ktail - kpeak) * exp(-ksmps / (sr * (kpeak > ktail ? .001 : .4)))
kbegin    =         max(0, dbamp((kfast + .0001) / (kslow + .0001)))
kend      =         max(0, dbamp((ktail + .0001) / (kfast + .0001)))
          xout      kbegin, kend
          endop

          instr     1
kpunch    init      .6            ; Punch, -1 to 1
ktail     init      -.3           ; Tail, -1 to 1
kout      init      -2            ; Output, -18 to 12
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
kbegin, kend Ears      aL, aR
kgain     =         limit(kbegin * kpunch * 1.5 + kend * ktail, -18, 12)
kgain     port      kgain, .002
again     =         interp(ampdb(kgain + kout))
          outs      (tanh(aL * again))*.89, (tanh(aR * again))*.89
          endin

          instr     2             ; the same music without the effect, to compare
aL, aR    diskin2   "mix-song.wav", 1, p2, 1
          outs      aL*.89, aR*.89
          endin
</CsInstruments>
<CsScore>
i 1 0    9.2
i 2 9.2  4.6
i 1 13.8 4.6
e
</CsScore>
</CsoundSynthesizer>
