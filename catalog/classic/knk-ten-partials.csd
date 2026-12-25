<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-ten-partials.csd: Ten Partials, Stretched and Warped
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

; ;used internally for simpadd
          opcode    genadditive, ak, kkiPOPpp
kamp, kfrq, inumvoice, katten0, kstretch, kwarp0, icnt, iphs xin
katten    =         katten0
kwarp     =         kwarp0
kwarp     =         abs(kwarp)
katten    *=        -1
kscale    =         kamp
kcnt      =         icnt * kwarp
ares      poscil    (kfrq >= sr/2 ? 0 : kamp), (kfrq >= sr/2 ? 0 : kfrq), -1, rnd(iphs)
          if (inumvoice > 0) then
khz       =         kfrq * (kcnt+1)/kcnt
kmodhz    =         khz * ((khz * 2) / khz) ^ abs(kstretch/(kcnt))
anewsig, knewscale genadditive (kamp * (ampdbfs(katten * kcnt))), kmodhz, inumvoice - 1, katten*-1, kstretch, kwarp, icnt + 1, iphs
ares      +=        anewsig
kscale    +=        knewscale
          endif
          xout      ares, kscale
          endop

; ;;simple additive tone generator
; ;;harmonic partials, with a stretch and a warp factor for special effects
; ;;iphs makes partial phases random by default, which sounds slightly different
; ;;to a constant phase. Constant phase can also cause amplitude spikes.
          opcode    simpadd, a, kkiPOPp
kamp, kfrq, inumvoice, katten, kstretch, kwarp, iphs xin
ares, kscale genadditive kamp, kfrq, inumvoice, katten, kstretch, kwarp, 1, iphs
          xout      ares * (kamp/kscale)
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
katten    init      2     ; Damping of the partials, 0 to 9
kstretch  init      0     ; Stretch, 0 to 4
kwarp     init      1     ; Warp, 0.5 to 3
ksend     init      0.15  ; Reverb, 0 to 1
kenv      linen     iamp, .25, p3, .4
kcps      init      icps
asig      simpadd   .4, kcps, 10, katten, kstretch, kwarp, 1
asig      =         asig * kenv / .4
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99    ; a hall for all the notes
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
