<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-random-walk.csd: Random Walk
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    random_walk, k, kiikk
kfreq, ilow, ihigh, ksteplow, kstephigh xin
ktrig     metro     kfreq
kval      init      random:i(ilow, ihigh)              ; gives us low and high freq range
          if ktrig = 1 then
ksig      =         random:k(ksteplow, kstephigh)      ; step size
kval      =         (kval + ksig)
kval      =         mirror((kval), ilow, ihigh)
          endif
          xout      kval
          endop

          instr     1
ksig      =         random_walk(8, 200, 400, -50, 50)  ; rate, lofrq,highfrq, lostep,histep
          printks2("random=%f\n", ksig)
asig      =         oscil(.2, ksig)
          outall    (asig)
          endin
</CsInstruments>
<CsScore>
i 1 0 10
</CsScore>
</CsoundSynthesizer>
