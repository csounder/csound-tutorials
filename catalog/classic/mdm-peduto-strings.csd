<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-peduto-strings.csd: String Section
; Alfonso Peduto. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

iwave     ftgen     1, 0, 4096, 10, 1, .5, .33, .25, .0, .1, .1, .1

gasendL   init      0
gasendR   init      0

          alwayson  "reverber"
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     1
icps      =         cpsmidinn(p4)
idur      =         8
kdtn      jspline   0.05, 0.4, 0.8
inote     =         icps
kcps      transeg   inote, idur*0.3, 2, inote -rnd(2), idur*0.3, 2, inote +rnd(2), idur*0.4, 2, inote-rnd(2)
iamp      =         2
kctrl     linseg    0, idur*0.80, iamp, idur*0.20, 0
amain     oscil     kctrl, kcps, 1
aflat     oscil     kctrl, kcps - .25, 1
asharp    oscil     kctrl, kcps + .25, 1
asig      =         amain + asharp + aflat
asig      butterlp  asig, (idur)*10
kpan      rspline   0, 1, 0.01, 2
a1, a2    pan2      asig, kpan
          outs      a1*3.9, a2*3.9

gasendL   =         gasendL+a1
gasendR   =         gasendR+a2
          endin

          instr     reverber
aL, aR    reverbsc  gasendL, gasendR, 0.85, 10000
          outs      aL*3.9, aR*3.9
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
