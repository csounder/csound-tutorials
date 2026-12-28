<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-warp-tones.csd: rst-warp-tones
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Warp Tones: stretch a sound in the time domain, and keep its pitch
; made for this library by Dr.B & Dr.C, December 2026
; No spectrum is used. The sound is cut into short overlapping pieces, and each new
; piece may move a little, until its wave fits the one before (WSOLA, Verhelst and Roelands, 1993).

          seed      0
giSnd1    ftgen     1, 0, 0, 1, "celloop1.wav", 0, 0, 1
giSnd2    ftgen     2, 0, 0, 1, "hamlet.aif", 0, 0, 1
giSnd3    ftgen     3, 0, 0, 1, "mu_oboeScale.aif", 0, 0, 1
giHann    ftgen     0, 0, 4096, 20, 2

          instr     1
icps      =         p4       ; Pitch: 261.63 is the pitch of the recording
iamp      =         p5       ; Loudness
isnd      =         p6       ; Sound, 1 to 3: cello | voice | oboe
kspeed    init      .4       ; Speed of time, 0 to 2
klen      init      .06      ; Length of a piece in seconds, .02 to .2
kfit      init      1        ; Look for the best fit, 0 to 1: no | yes
irate     =         icps / 261.6256
ilen      =         ftlen(isnd)
kpos      init      0        ; where we should be
klast     init      0        ; where the last piece would go on by itself
kenv      linsegr   0, .01, 1, .15, 0
kwait     init      0
          if kwait <= 0 then
khop      =         int(klen * .5 * kr) * ksmps ; from piece to piece: half a length, in samples
kwait     =         khop
kbest     =         0
          if kfit > .5 then  ; try 81 places near by, and compare 48 samples each
kmax      =         -1e9
ktry      =         -400
          while ktry <= 400 do
ksum      =         0
kn        =         0
          while kn < 48 do
ksum      +=        table:k(klast + kn * 11, isnd, 0, 0, 1) * table:k(kpos + ktry + kn * 11, isnd, 0, 0, 1)
kn        +=        1
          od
          if ksum > kmax then
kmax      =         ksum
kbest     =         ktry
          endif
ktry      +=        10
          od
kmid      =         kbest    ; then look again, sample by sample
ktry      =         kmid - 9
          while ktry <= kmid + 9 do
ksum      =         0
kn        =         0
          while kn < 48 do
ksum      +=        table:k(klast + kn * 11, isnd, 0, 0, 1) * table:k(kpos + ktry + kn * 11, isnd, 0, 0, 1)
kn        +=        1
          od
          if ksum > kmax then
kmax      =         ksum
kbest     =         ktry
          endif
ktry      +=        1
          od
          endif
kat       =         (kpos + kbest + ilen) % ilen
          event     "i", 2, 0, 2 * khop / sr, kat, irate, iamp * kenv, isnd
klast     =         kat + khop * irate
          endif
kwait     -=        ksmps
kpos      =         (kpos + kspeed * ksmps) % ilen
          endin

          instr     2        ; one piece
aphs      line      p4, p3, p4 + p3 * p5 * sr
asig      table3    aphs, p7, 0, 0, 1
awin      poscil    1, 1 / p3, giHann
asig      *=        awin * p6
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0    6 261.63 .7 1
i 1 6.2  5 196    .7 1
i 1 11.4 6 261.63 .8 2
i 1 17.6 5 392    .6 3
e
</CsScore>
</CsoundSynthesizer>
