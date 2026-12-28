<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-mosaic-keys.csd: Mosaic Keys
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Mosaic Keys: concatenative synthesis on a keyboard
; made for this library by Dr.B & Dr.C, December 2026,
; after the idea of CataRT by Diemo Schwarz (IRCAM)

          seed      0

giSnd1    ftgen     1, 0, 0, 1, "hamlet.aif", 0, 0, 1    ; a voice
giSnd2    ftgen     2, 0, 0, 1, "celloop1.wav", 0, 0, 1  ; a cello
giSnd3    ftgen     3, 0, 0, 1, "drumsMlp.wav", 0, 0, 1  ; drums
giSnd4    ftgen     4, 0, 0, 1, "mu_oboeScale.aif", 0, 0, 1 ; an oboe that plays scales

giUnit    =         2205                                 ; one unit is a twentieth of a second
giMost    =         160                                  ; at most so many units from each sound
giWin     ftgen     0, 0, 4096, 20, 2                    ; every unit fades in and out

giNum[]   init      5                                    ; how many units each sound has
giLoud[][] init      5, giMost                           ; how loud each unit is, from 0 to 1
giBri[][] init      5, giMost                            ; and how bright

; Cut one sound into units, and measure each of them. Loudness is the mean power.
; Brightness is how often the wave crosses zero: cheap, and good enough.
          opcode    Measure, 0, i
isnd      xin
inum      =         min(int(ftlen(isnd) / giUnit) - 1, giMost)
giNum[isnd] =         inum
iL[]      init      giMost
iB[]      init      giMost
iu        =         0
          while iu < inum do
ip        =         iu * giUnit
iend      =         ip + 1024
ipow      =         0
izer      =         0
iold      =         0
          while ip < iend do
ix        table     ip, isnd
ipow      +=        ix * ix
izer      +=        (ix * iold < 0 ? 1 : 0)
iold      =         ix
ip        +=        1
          od
iL[iu]    =         ipow
iB[iu]    =         izer
iu        +=        1
          od
; replace each value by its rank, so that all four sounds use the whole scale
iu        =         0
          while iu < inum do
il        =         0
ib        =         0
iv        =         0
          while iv < inum do
il        +=        (iL[iv] < iL[iu] ? 1 : 0)
ib        +=        (iB[iv] < iB[iu] ? 1 : 0)
iv        +=        1
          od
giLoud[isnd][iu] =         il / inum
giBri[isnd][iu] =         ib / inum
iu        +=        1
          od
          endop

          Measure   1
          Measure   2
          Measure   3
          Measure   4

; Which unit of this sound is nearest to a loudness and a brightness?
; kfree throws a little dice, so that it is not always the same one.
          opcode    Nearest, k, kkkk
ksnd, kloud, kbri, kfree xin
kbest     =         0
kmin      =         100
ku        =         0
          while ku < giNum[ksnd] do
kd        =         (giLoud[ksnd][ku] - kloud)^2 + (giBri[ksnd][ku] - kbri)^2 + abs(rnd31:k(kfree * kfree, 0))
          if kd < kmin then
kmin      =         kd
kbest     =         ku
          endif
ku        +=        1
          od
          xout      kbest
          endop

          instr     20                                   ; play one unit
isnd      =         p4
iunit     =         p5
iamp      =         p6
irate     =         p7
ipan      =         p8
aphs      line      iunit * giUnit, p3, iunit * giUnit + p3 * irate * sr
asig      table3    aphs, isnd
awin      poscil    1, 1 / p3, giWin
aL, aR    pan2      asig * awin * iamp, ipan
          outs      aL, aR
          endin

          instr     10                                   ; the key asks for a brightness, the touch for a loudness
icps      =         p4                                   ; Pitch
iamp      =         p5                                   ; Loudness
kcorp     init      1                                    ; Sound, 1 to 4: voice | cello | drums | oboe
kper      init      14                                   ; Units per second, 2 to 40
klen      init      .12                                  ; Length of a unit, .03 to .4
kfree     init      .15                                  ; Freedom of choice, 0 to 1
ktune     init      0                                    ; Follow the key, 0 to 1: no | yes
ibri      =         limit(logbtwo(icps / 65.4) / 4.5, 0, 1)
iloud     =         limit(iamp, 0, 1)
kenv      linsegr   0, .02, 1, .15, 0
ktrig     metro     kper
          if ktrig == 1 then
ksnd      =         int(kcorp + .5)
kunit     Nearest   ksnd, iloud, limit(ibri + randomi:k(-.08, .08, 3), 0, 1), kfree
krate     =         (ktune > .5 ? icps / 261.6 : 1)
          event     "i", 20, 0, klen, ksnd, kunit, kenv * (.25 + .5 * iloud), krate, .5 + rnd31:k(.4, 0)
          endif
          endin
</CsInstruments>
<CsScore>
i 10 .1  3.8 87.3   .8
i 10 2   2   1046.5 .5
i 10 4.2 1   130.8  .5
i 10 5.2 1   261.6  .6
i 10 6.2 1   523.3  .7
i 10 7.2 1   1046.5 .8
i 10 8.4 5   174.6  .9
i 10 9.4 4   698.5  .4
i 10 14  1   1046.5 .3
i 10 15  1   523.3  .6
i 10 16  1   261.6  .8
i 10 17  6   98     1
e
</CsScore>
</CsoundSynthesizer>
