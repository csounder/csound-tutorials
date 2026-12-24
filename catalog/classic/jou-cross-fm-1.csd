<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-cross-fm-1.csd: Cross Frequency Modulation
; François Pinot. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
idur      =         p3
iamp      =         p4
ifrq1     =         p5
ifrq2     =         p6
inx1a     =         p7
inx1b     =         p8
inx2a     =         p9
inx2b     =         p10
icps      =         p11
ifn1      =         p12
ifn2      =         p13
kndx1     line      inx1a, idur, inx1b
kndx2     line      inx2a, idur, inx2b
kenv      linen     iamp, 0.05, idur, 0.2
a1, a2    crossfm   ifrq1, ifrq2, kndx1, kndx2, icps, ifn1, ifn2
          outs      (a1*kenv)*.85, (a2*kenv)*.85
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
; sine wave
f 1 0 16384 10 1
; pseudo square wave
f 2 0 16384 10 1000 0 333.333 0 200 0 142.857 0 111.111 0 90.909 0 76.923 0 66.667 0 58.824 0 52.632
    0

i 1 0.0   5    0.5 1465.604 652.350 2.854 0.749 0.752 4.491 1 1 1
i 1 4.6   6.4  0.5 1465.604 652.350 0.749 2.854 4.491 0.752 1 2 1
i 1 11.0  7    0.5 1465.604 652.350 2.854 0.749 0.752 4.491 1 1 1
i 1 17.44 8.56 0.5 1465.604 653.350 0.749 2.854 4.491 0.752 1 1 1
</CsScore>
</CsoundSynthesizer>
