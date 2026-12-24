<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-phasor-pulse.csd: A Pulse from Two Phasors
; Unknown author. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

givarpulsetbl_1 ftgen     299, 0, 8193, -7, -1.0, 192, 1.0, 8000, 1.0
givarpulsetbl_2 ftgen     298, 0, 8193, -7, 0.0, 4042, 0.0, 100, -2.0, 4050, -2.0

          opcode    varpulse, a, kk

kwidth, kfrq xin

koffset   =         (1-kwidth)/2.0
aphs      phasor    kfrq
aindx1    =         aphs/2.0
aindx2    =         aphs/2.0 + koffset
asig1     tablei    aindx1, givarpulsetbl_1, 1  ; normalized access
asig2     tablei    aindx2, givarpulsetbl_2, 1
asig      =         asig1 + asig2
          xout      asig

          endop

          instr     1                           ; Phasor Pulse

p3        =         p3*1.5
ilen      =         p3
iamp      =         ampdbfs(p4)
ifrq      =         cpspch(p5)

kwidth    linseg    0, ilen, 1
kenv      linseg    0, 0.02, 1, ilen-0.05, 1, 0.03, 0
asig      varpulse  kwidth, ifrq
          outs      asig*kenv*iamp, asig*kenv*iamp

          endin
</CsInstruments>
<CsScore>
i 1 0 0.2 -20 7.00
i 1 + 0.2 -18 8.00
i 1 + 0.2 -16 7.03
i 1 + 0.2 -14 6.03
i 1 + 0.2 -12 5.10
i 1 + 0.2 -10 6.10
i 1 + 0.2 -8  7.00
</CsScore>
</CsoundSynthesizer>
