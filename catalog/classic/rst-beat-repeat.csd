<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-beat-repeat.csd: rst-beat-repeat
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Beat Repeat
; made for this library by Dr.B & Dr.C, December 2026
; Now and then it holds on to a small piece of the loop, and plays it again and again.

          seed      0
giDrum    ftgen     1, 0, 0, 1, "drumsMlp.wav", 0, 0, 1 ; two seconds, one bar

          instr     1
icps      =         p4                  ; Pitch: 261.63 is the pitch of the recording
iamp      =         p5                  ; Loudness
kchance   init      .7                  ; Chance, 0 to 1
kgrid     init      16                  ; Grid: parts of a bar, 4 to 64
kvari     init      1                   ; How much the grid may change, 0 to 3
kgate     init      .25                 ; How long it lasts, in bars, .06 to 1
kfall     init      -.8                 ; Each repeat goes up or down in semitones, -4 to 4
kdecay    init      .9                  ; Each repeat is this much softer, .5 to 1
irate     =         icps / 261.6256
ilen      =         ftlen(giDrum)
kpos      init      0                   ; the place in the bar, from 0 to 1. It never stops
kold      init      -1
khold     init      0
kstart    init      0
ksize     init      .0625
kgone     init      0
kpos      =         (kpos + irate * ksmps / ilen) % 1
kq        =         int(kpos * 4)       ; at every quarter it throws the dice
          if kq != kold then
kold      =         kq
          if khold == 0 && random:k(0, 1) < kchance then
khold     =         1
kgone     =         0
kstart    =         kq / 4
ksize     =         1 / (kgrid * pow(2, int(random:k(0, kvari + .999))))
          endif
          endif
kread     =         kpos
kn        =         0
          if khold == 1 then
kn        =         int(kgone / ksize)  ; the repeat that we are in
kread     =         kstart + (kgone - kn * ksize) * semitone(kn * kfall)
kgone     =         kgone + irate * ksmps / ilen
          if kgone >= kgate then
khold     =         0
          endif
          endif
kjump     =         (abs(kread - delayk(kread, ksmps / sr)) > .002 ? 0 : 1)
asig      table3    interp(kread * ilen), giDrum, 0, 0, 1
asig      *=        interp(kjump)       ; no click where it jumps
asig      *=        pow(kdecay, kn) * linsegr:a(0, .003, 1, .05, 0) * iamp
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1 0 8 261.63 .8
i 1 8 8 220    .8
e
</CsScore>
</CsoundSynthesizer>
