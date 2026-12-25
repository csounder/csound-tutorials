<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-call-to-attention.csd: A Call to Attention
; Paul Batchelor. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr = 44100
; ksmps = 441

gisine    ftgen     0, 0, 4096, 10, 1
gaL       init      0
gaR       init      0
gaL2      init      0
gaR2      init      0
gaDlyL    init      0
gaDlyR    init      0
          instr     1
idrop     random    0, 1
irel      =         4

kjit      jitter    0.004, 1, 4
          if(idrop < 0.8) then
ipch      =         cpsmidinn(p4)
kpch      =         ipch + (1 + kjit)
          else
ipch_a    =         cpsmidinn(p4)
ipch_b    =         cpsmidinn(p4 - 0.5)
kpch      linsegr   ipch_a, irel, ipch_b
kpch      =         kpch + (1 + kjit)

          endif
iamp      =         p5 * 0.74
ipan      =         p6
inumh     =         4
ilow      =         0
imul      =         2
kdrop     expsegr   1, irel, 0.95
a1        gbuzz     iamp, kpch, inumh, ilow, imul, gisine
; smooth it out
a1        moogvcf   a1, 2500, 0
; aenv madsr 5, 5, 0.8, irel
aenv      linsegr   0, 5, 1, 5, 0.8, irel, 0
a1        =         a1 * aenv
aL, aR    pan2      a1, ipan
; iamp = p5
          outs      aL*2.6, aR*2.6
gaL       =         gaL + aL * 0.3
gaR       =         gaR + aR * 0.3
gaDlyL    =         gaDlyL + aL * 0.1
gaDlyR    =         gaDlyR + aR * 0.1
          endin

          instr     999
aL, aR    reverbsc  gaL, gaR, 0.94, 15000
agate     linsegr   1, 6, 0
          outs      (aL * agate)*2.6, (aR * agate)*2.6
gaL       =         0
gaR       =         0
          endin

; cloud reverb
          instr     998
aL, aR    reverbsc  gaL2, gaR2, 0.98, 15000
agate     linsegr   1, 6, 0
          outs      (aL * agate)*2.6, (aR * agate)*2.6
gaL2      =         0
gaR2      =         0
          endin

          instr     888
aL        init      0
aR        init      0
idlyL     =         p4
idlyR     =         p5
ifdbkL    =         p6
ifdbkR    =         p7
aL        delay     gaDlyL + aL * ifdbkL, idlyL
aR        delay     gaDlyR + aR * ifdbkR, idlyR
aL        moogvcf   aL, 3000, 0
aR        moogvcf   aR, 3000, 0
agate     linsegr   1, 6, 0
          outs      (aL * agate)*2.6, (aR * agate)*2.6
gaDlyL    =         0
gaDlyR    =         0
          endin

          instr     2
icps      =         p4
iamp      =         p5 * 0.8
ipan      =         p6
anoise    rand      iamp

aline     linseg    0, p3 * 0.5, 1, p3 * 0.5, 0

anoise    moogvcf   anoise, 300 + icps*aline, 0.6 * (1 - aline)
anoise    buthp     anoise, icps - (icps * 0.2)

anoise    =         anoise * aline
aL, aR    pan2      anoise, ipan
          outs      anoise*2.6, anoise*2.6
gaL2      =         gaL2 + anoise
gaR2      =         gaR2 + anoise
          endin

          instr     3
icps      =         cpsmidinn(p4) * 0.5
icps2     =         cpsmidinn(p4 + 0.05) * 0.5
icps3     =         cpsmidinn(p4 - 0.05) * 0.5
iamp      =         p5
a1        vco2      iamp, icps
a2        vco2      iamp, icps2
a3        vco2      iamp, icps3

a1        sum       a1, a3, a3
a1        =         a1 * 0.3

kenv      linseg    0, 2.4, 1, 2, 0.7

a1        moogvcf   a1, 1000 * kenv, 0.4

agate     linsegr   1, 3, 0

aL        =         a1 * agate
aR        =         aL
          outs      aL*2.6, aR*2.6
gaL2      =         gaL2 + aL * 0.6
gaR2      =         gaR2 + aR * 0.6
          endin
</CsInstruments>
<CsScore>
t 0 70
i 1   0  5       71   0.1  0
i 1   25 5       71   0.15 1
i 1   4  5       66   0.1  0.5
i 1   21 5       66   0.15 0.6
i 1   38 5       66   0.1  0.4
i 1   8  5       64   0.1  0.1
i 1   20 5       64   0.15 0.2
i 1   32 5       64   0.1  0.3
i 1   44 5       64   0.17 0.2
i 1   12 5       75   0.1  0.9
i 1   35 5       75   0.15 0.8
i 1   14 5       78   0.1  0
i 1   34 5       78   0.15 1
i 1   16 5       68   0.1  0.5
i 1   45 5       68   0.15 0.6
i 2   10 14      1000 0.1  0
i 2   40 6.66667 1000 0.01 1
i 2   20 12      500  0.1  0.8
i 2   30 10      200  0.1  0.5
i 2   24 3       2000 0.1  0.9
i 2   38 5       900  0.1  0.1
i 999 0  36
i 998 0  36
i 888 0  36      1    1    0.8 0.6
</CsScore>
</CsoundSynthesizer>
