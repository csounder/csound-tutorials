<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-expressive-dynamics.csd: Expressive Dynamics
; Steven Yi. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; chn_k("dynamics", 3, 0)
; chn_k("dynamics2", 3, 0)
; gkdyn init 0.25

          instr     1
Schan     =         p4
          chnset(p5, Schan)
; gkdyn init p5
          turnoff
          endin

          instr     2
kval      =         line(p5, p3, p6)
Schan     =         p4
          chnset(kval, Schan)
; gkdyn = kval
          endin

          instr     100

ipch      =         cps2pch(p4, 12)
iarticulation =         p5
kdyn      =         chnget("dynamics")
; kdyn = gkdyn

aenv      =         transegr(0, 0.1, 2, 1, 0.5, -2, 0)

asig      =         vco2(1.0, ipch, 10)
asig      +=        vco2(0.5, ipch * 2)
asig      =         moogladder(asig, 500 + (2000 * aenv * kdyn), 0.25)

asig      *=        aenv * kdyn * 2/3

          outs      asig, asig

          endin

          instr     101

ipch      =         cps2pch(p4, 12)
iarticulation =         p5
kdyn      chnget    "dynamics2"
; kdyn = gkdyn

aenv      =         transegr(0, 0.1, 2, 1, 0.5, -2, 0)

asig      =         vco2(1.0, ipch)
asig      +=        vco2(0.5, ipch * 2)
asig      =         moogladder(asig, 1000 + (3000 * aenv * kdyn), 0.25)

asig      *=        aenv * kdyn * 2/3

          outs      asig, asig

          endin
</CsInstruments>
<CsScore>
; i1 0 0.1 "dynamics" 0.25

i 100 0 0.25 8.00 0
i 100 + 0.25 8.03 0
i 100 + 0.25 8.00 0
i 100 + 0.25 8.03 0
i 100 + 0.5  8.00 0
i 100 + 0.5  8.03 0
i 100 + 0.5  8.07 0
i 100 + 4.0  9.00 0

i 101 1.0 5.5 7.00 0
i 101 1.5 5.0 7.07 0

i 2 0   1.0 "dynamics" 0.25 0.1
i 2 1.0 1.5 "dynamics" 0.1  0.5
i 2 2.5 4.0 "dynamics" 0.5  0.05

i 2 1.0 2.5 "dynamics2" 0.05 0.25
i 2 3.5 2.0 "dynamics2" 0.25 0.05
</CsScore>
</CsoundSynthesizer>
