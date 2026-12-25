<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-random-walk.csd: Random Walk
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    RandomWalkA, a, kiii
          setksmps  1
kstep, imin, imax, iseed xin
k1        init      (imin + imax) * 0.5
k2        rnd31     kstep, 0, iseed
k1        mirror    k1 + k2, imin, imax
aout      upsamp    k1
          xout      aout
          endop

          opcode    RandomWalkK, k, kiii
kstep, imin, imax, iseed xin
k1        init      (imin + imax) * 0.5
k2        rnd31     kstep, 0, iseed
k1        mirror    k1 + k2, imin, imax
          xout      k1
          endop

          instr     1

afoo      RandomWalkA 200, -10000, 10000, 0
          outall    afoo/11703

          endin
</CsInstruments>
<CsScore>
t 0 60
i 1 0 5
e
</CsScore>
</CsoundSynthesizer>
