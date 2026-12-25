<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; knk-bell-piano.csd: Bell Piano
; Thorin Kerr. From The Csound Catalog: Live Coding Sounds by Thorin Kerr. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvL     init      0
garvR     init      0

gicarfn   ftgen     0, 0, 512, 10, 1, 0, 0.05, 0, 0.01

gimodfn   ftgen     0, 0, 512, 10, 1, 0.1, 0.3, 0.02, 0.1

          opcode    bellpno, a, iiippj
iamp, ifrq, imod, ir1, ir2, ivib0 xin
ivib      =         ivib0
ivib      =         (ivib == -1 ? 0.4 : ivib)
ifq2      =         ifrq*ir1
ifq1      =         ifrq*ir2

kvib      vibr      linseg:k(0, 0.45, 0, 0.01, 4), 5, -1

aenv      transeg   iamp, p3-0.01, -(p3*iamp), 0
adyn      transeg   ifq2*imod*iamp, p3, -1, 0.0

amod      oscili    adyn, ifq2, gimodfn
a1        oscili    iamp*aenv, (ifq1+amod) + (kvib * ivib), gicarfn

          xout      a1
          endop

          instr     1
icps      =         cpsmidinn(p4)
iamp      =         p5 / 127 * 0.4

ksend     init      0.15  ; Reverb, 0 to 1
imod      init      2
ivib      init      .4
asig      bellpno   iamp, icps, imod, 1, 1, ivib
aL        =         asig
aR        =         asig
          outs      aL*3, aR*3
garvL     =         garvL + aL * ksend
garvR     =         garvR + aR * ksend
          endin

          instr     99    ; a hall for all the notes
aL, aR    reverbsc  garvL, garvR, 0.8, 9000
          outs      aL*3, aR*3
          clear     garvL, garvR
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1  0   0.8 60 90
i 1  0.4 0.8 64 75
i 1  0.8 0.8 67 85
i 1  1.2 1.2 72 80
i 1  1.8 0.8 71 100
i 1  2.2 0.8 67 90
i 1  2.6 0.8 65 75
i 1  3   1   62 85
i 1  3.6 3   60 80
i 1  3.6 3   64 100
i 1  3.6 3   67 90
i 1  3.6 3   76 75
i 99 0   9.1
e
</CsScore>
</CsoundSynthesizer>
