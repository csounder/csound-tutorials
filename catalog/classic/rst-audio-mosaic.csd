<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-audio-mosaic.csd: Audio Mosaic
; Dr.B & Dr.C (co-designed by Richard Boulanger and Dr.C). From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Audio Mosaic: one sound is rebuilt with the pieces of another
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

          instr     10                                   ; walk through the target, and look for the nearest unit
icps      =         p4                                   ; Pitch: 261.63 is the pitch of the recordings
iamp      =         p5                                   ; Loudness
ktarg     init      3                                    ; What it says, 1 to 4: voice | cello | drums | oboe
kcorp     init      1                                    ; What it is made of, 1 to 4: voice | cello | drums | oboe
kspeed    init      1                                    ; Speed, .1 to 2
kfree     init      .05                                  ; Freedom of choice, 0 to 1
klen      init      .11                                  ; Length of a unit, .03 to .4
kmix      init      0                                    ; How much of the original, 0 to 1
irate     =         icps / 261.6256
kenv      linsegr   0, .01, 1, .1, 0
kpos      init      0
ktarg     =         int(ktarg + .5)
kcorp     =         int(kcorp + .5)
ktrig     metro     20 * kspeed
          if ktrig == 1 then
kT        =         kpos % giNum[ktarg]
kloud     =         giLoud[ktarg][kT]
kbri      =         giBri[ktarg][kT]
kunit     Nearest   kcorp, kloud, kbri, kfree
kpan      =         .3 + .4 * kbri
          event     "i", 20, 0, klen, kcorp, kunit, kenv * iamp * (.15 + .85 * kloud), irate, kpan
          if kmix > 0 then
          event     "i", 20, 0, klen, ktarg, kT, kenv * iamp * kmix, 1, .5
          endif
kpos      +=        1
          endif
          endin
</CsInstruments>
<CsScore>
i 10 .1   8 261.63 .8
i 10 8.6  4 130.81 .8
i 10 12.8 4 392    .7
i 10 17   8 261.63 .8
i 10 17   8 174.61 .6
e
</CsScore>
</CsoundSynthesizer>
