<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-morsi-jazzy.csd: Jazzy
; Mo Morsi. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          zakinit   30, 30

giKickDrum2Sine ftgen     0, 0, 1024, 10, 1
giSnare4Sine ftgen     0, 0, 65536, 10, 1

; KickDrum
          instr     2
iamp      =         p4
ifrq      =         p5
ires      =         p6
k1        expon     ifrq, 0.2, ifrq / 1.01
k2        expon     ires, 0.2, ires/2
a1        oscil     iamp, k1, giKickDrum2Sine
a2        reson     a1, k2, 50000
a3        butterlp  a2+a1, k1, 1
a4        butterlp  a3, k1, 1
a5        butterlp  a4, 2500, 1
a6        butterhp  a5, 30
a7        butterhp  a6, 30
a8        linseg    0, 0.01, 1, 0.09, 0.2, 0.12, 0
          outs      (a7*a8)*.084, (a7*a8)*.084
          endin

; ClosedHighHat
          instr     3
iamp      =         p4
ifrq      =         p5
p3        =         0.1
aenv      expon     10, p3, 0.001
asig      noise     aenv*iamp, 0
asig      butterhp  asig, ifrq
          outs      asig*.084, asig*.084
          endin

; SnareDrum
          instr     4
iamp      =         p4
icps0     =         p5
icps1     =         2.0 * icps0
kcps      port      icps0, 0.007, icps1
kcpsx     =         kcps * 1.5
kfmd      port      0.0, 0.01, 0.7
aenv1     expon     1.0, 0.03, 0.5
kenv2     port      1.0, 0.008, 0.0
aenv2     interp    kenv2
aenv3     expon     1.0, 0.025, 0.5
a_        oscili    1.0, kcps, giSnare4Sine
a1        oscili    1.0, kcps * (1.0 + a_*kfmd), giSnare4Sine
a_        oscili    1.0, kcpsx, giSnare4Sine
a2        oscili    1.0, kcpsx * (1.0 + a_*kfmd), giSnare4Sine
a3        unirand   2.0
a3        =         a3 - 1.0
a3        butterbp  a3, 6000, 8000
a3        =         a3 * aenv2
a0        =         a1 + a2*aenv3 + a3*1.0
a0        =         a0 * aenv1
          outs      (a0*iamp)*.084, (a0*iamp)*.084
          endin

; ManualPluck
          instr     5
ipch      =         p4
aenv      linsegr   0, 0.005, p5, p3-0.105, p5, 0.1, 0
ipick     =         0.4
asig      wgpluck2  0.98, 1, cpspch(ipch), ipick, 0.6
asig      =         asig * aenv
          zawm      asig, 0
          endin

; RCW::Effects::Filter
          instr     6
asig      zar       0
aout      butterlp  asig, 200
          outs      aout*.084, aout*.084
          zacl      0, 0
          endin
</CsInstruments>
<CsScore>
{20 COUNT1
i 2 [0.0 + 2.9 * $COUNT1] 0.5 1.0 45 100
}
{20 COUNT2
i 2 [1.44 + 2.9 * $COUNT2] 0.5 1.0 45 100
}
{20 COUNT3
i 2 [2.52 + 2.9 * $COUNT3] 0.5 1.0 45 100
}
{20 COUNT4
i 3 [0.36 + 2.9 * $COUNT4] 0.4 1.0 7000
}
{20 COUNT5
i 3 [1.08 + 2.9 * $COUNT5] 0.4 1.0 7000
}
{20 COUNT6
i 3 [1.8 + 2.9 * $COUNT6] 0.4 1.0 7000
}
{20 COUNT7
i 4 [0.72 + 2.9 * $COUNT7] 0.4 1.0 147
}
{20 COUNT8
i 4 [1.35 + 2.9 * $COUNT8] 0.4 1.0 147
}
{20 COUNT9
i 4 [2.16 + 2.9 * $COUNT9] 0.4 1.0 147
}
{10 COUNT11
i 5 [11.6 + 6.1 * $COUNT11]  0.5  5.02 1.0
i 5 [12.1 + 6.1 * $COUNT11]  0.5  5.07 1.0
i 5 [12.6 + 6.1 * $COUNT11]  1.35 6.0  1.0
i 5 [13.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [14.45 + 6.1 * $COUNT11] 0.5  5.02 1.0
i 5 [14.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [15.45 + 6.1 * $COUNT11] 0.5  6.0  1.0
i 5 [15.95 + 6.1 * $COUNT11] 0.5  5.07 1.0
i 5 [16.45 + 6.1 * $COUNT11] 1.25 5.04 1.0
}
i 6 0.0 78.7
</CsScore>
</CsoundSynthesizer>
