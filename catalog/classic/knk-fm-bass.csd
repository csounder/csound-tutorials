<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-fm-bass.csd: FM Bass
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

          opcode    bassfm, a, kkk
kamp, kpit, kmod xin
kfmndx    =         100*(2^kmod)/kpit  ; richer harmonics with lower frequencies
kmndx     =         kfmndx * transeg:k(1, limit(abs(p3), 0.5, 7), -3, 0.25)
aenv      =         mxadsr:a(0.007, 0, 1, 0.2, 0, 0.1)
ares      foscili   kamp, kpit, 1, 1, kmndx, -1
          xout      ares*aenv
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
kmod      init      2                  ; Modulation, 0 to 5
ksend     init      0.15               ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      bassfm    kenv, kcps, kmod
aL        =         asig
aR        =         asig
          outs      aL, aR
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99                 ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL, aR
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0    0.4   36 90
i 1  0.5  0.2   36 75
i 1  0.75 0.2   48 85
i 1  1    0.4   36 80
i 1  1.5  0.4   39 100
i 1  2    0.4   31 90
i 1  2.5  0.4   36 75
i 1  3    0.4   43 85
i 1  3.5  0.9   34 80
i 1  4.5  0.4   36 100
i 1  5    0.2   48 90
i 1  5.25 0.4   36 75
i 1  5.75 0.4   39 85
i 1  6.25 0.4   41 80
i 1  6.75 0.4   43 100
i 1  7.25 3     36 90
i 99 0    12.75
e
</CsScore>
</CsoundSynthesizer>
