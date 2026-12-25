<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-wide-square-pad.csd: Wide Square Pad
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

giwavea   vco2init  1, 256  ; the waves for vco2ft: sawtooth, triangle and square
giwaveb   vco2init  16, giwavea
giwavec   vco2init  8, giwaveb

          opcode    padoscilst, aa, kkkij
kamp, kcps, kwidth, iwave, iovrlap0 xin
iovrlap   =         iovrlap0
; aL, aR padoscil kamp, kcps, kwidth(0 - 1), iwave(0-4,-5)

iovrlap   =         (iovrlap == -1 ? 45 : iovrlap)

; FM depth in Hz
kfmd1     =         expcurve(kwidth, 15) * 0.25 * kcps
kfnum     vco2ft    kcps, iwave

; ares oscbnk   kcps, kamd, kfmd, kpmd, iovrlap, iseed, kl1minf, kl1maxf, kl2minf, kl2maxf, ilfomode, keqminf, keqmaxf, keqminl, keqmaxl, keqminq, keqmaxq, ieqmode, kfn [, il1fn] [, il2fn] [, ieqffn] [, ieqlfn] [, ieqqfn] [, itabl] [, ioutfn]
a1        oscbnk    kcps, 1.0, kfmd1, 0, 45, rnd:i(100), 0.1, 6.7, 0.15, 0.8, 132, 0.1, 0.3, 0, 0, 0, 0, -1, kfnum, -1, -1
a2        oscbnk    kcps, 1.0, kfmd1, 0, 45, rnd:i(100), 0.1, 6.7, 0.17, 0.8, 132, 0.1, 0.3, 0, 0, 0, 0, -1, kfnum, -1, -1

          if (iwave == 0) then
iwvscale  =         0.08
          elseif (iwave == 1) then
iwvscale  =         0.17
          elseif (iwave == 2) then
iwvscale  =         0.0051
          elseif (iwave == 3) then
iwvscale  =         0.05
          else
iwvscale  =         0.1
          endif

aoutL     =         a1 * iwvscale * kamp
aoutR     =         a2 * iwvscale * kamp

          xout      aoutL, aoutR

          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kwidth    init      0.4     ; Width, 0 to 1
ksend     init      0.15    ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
aL, aR    padoscilst kenv, kcps, kwidth, 3
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99      ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0 4    48 90
i 1  0 4    60 75
i 1  0 2    64 85
i 1  0 4    67 80
i 1  2 2    65 100
i 1  4 4    43 90
i 1  4 2    59 75
i 1  4 4    62 85
i 1  4 4    67 80
i 1  6 2    60 100
i 1  8 5    48 90
i 1  8 5    60 75
i 1  8 5    64 85
i 1  8 5    72 80
i 99 0 15.5
e
</CsScore>
</CsoundSynthesizer>
