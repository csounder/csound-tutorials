<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-wobble-bass.csd: Wobble Bass
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gi_cubicb ftgen     0, 0, 512, 8, 0, 128, 1, 128, 0, 256, 0

gienvlpxrrise ftgen     0, 0, 129, -7, 0, 128, 1

gi_cosine ftgen     0, 0, 16384, 11, 1, 1

          opcode    basswobbler, a, kkk
kamp, kcps, krate xin

adeclick  envlpxr   1, 0.002, 0, gienvlpxrrise, 1, 0.01

kwobbler  =         oscil3(0.5, krate) + 0.5
ares1     gbuzz     kamp, kcps + jspline:k(kcps*0.00625, 0.2, 7.7), 8, 1, kwobbler, gi_cosine
ares2     gbuzz     kamp, (kcps/2) + jspline:k(kcps*0.00625, 2.5, 3), 8, 2, kwobbler, gi_cosine
ares3     distort   ares1, (kwobbler + 0.1) * 2.3, gi_cubicb
ares      =         (ares1 + (ares2 * 2) + ares3)
ares      =         ares * adeclick

          xout      ares
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4
krate     init      3     ; Wobbles per second, 0.2 to 12
ksend     init      0.15  ; Reverb, 0 to 1
kenv      linen     iamp, .02, p3, .08
kcps      init      icps
asig      basswobbler kenv*.5, kcps, krate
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
