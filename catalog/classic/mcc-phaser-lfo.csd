<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-phaser-lfo.csd: Phaser with an LFO
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2012)
; http://iainmccurdy.org/csound.html

          opcode    Phaser, a, akkkKki
ain, krate, kdepth, kfreq, kstages, kfback, ishape xin          ; READ IN INPUT ARGUMENTS
          if ishape=1 then
klfo      lfo       kdepth*0.5, krate, 1                        ; LFO FOR THE PHASER (TRIANGULAR SHAPE)
          elseif ishape=2 then
klfo      lfo       kdepth*0.5, krate, 0                        ; LFO FOR THE PHASER (SINE SHAPE)
          elseif ishape=3 then
klfo      lfo       kdepth*0.5, krate, 2                        ; LFO FOR THE PHASER (SQUARE SHAPE)
          elseif ishape=4 then
klfo      lfo       kdepth*0.5, krate, 4                        ; LFO FOR THE PHASER (SAWTOOTH)
          elseif ishape=5 then
klfo      lfo       kdepth*0.5, krate, 5                        ; LFO FOR THE PHASER (SAWTOOTH)
          elseif ishape=6 then
klfo      randomi   -kdepth*0.5, kdepth*0.5, krate*8            ; LFO FOR THE PHASER (RANDOMI SHAPE)
klfo      portk     klfo, 1/(krate*8)                           ; SMOOTH CHANGES OF DIRECTION
          elseif ishape=7 then
klfo      randomh   -kdepth*0.5, kdepth*0.5, krate              ; LFO FOR THE PHASER (RANDOMH SHAPE)
          endif
aout      phaser1   ain, cpsoct((klfo+(kdepth*0.5)+kfreq)), kstages, kfback ; PHASER1 IS APPLIED TO THE INPUT AUDIO
          xout      aout                                        ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          opcode    PhaserSt, aa, aakkkKki
ainL, ainR, krate, kdepth, kfreq, kstages, kfback, ishape xin   ; READ IN INPUT ARGUMENTS
          if ishape=1 then
klfo      lfo       kdepth*0.5, krate, 1                        ; LFO FOR THE PHASER (TRIANGULAR SHAPE)
          elseif ishape=2 then
klfo      lfo       kdepth*0.5, krate, 0                        ; LFO FOR THE PHASER (SINE SHAPE)
          elseif ishape=3 then
klfo      lfo       kdepth*0.5, krate, 2                        ; LFO FOR THE PHASER (SQUARE SHAPE)
          elseif ishape=4 then
klfo      lfo       kdepth*0.5, krate, 4                        ; LFO FOR THE PHASER (SAWTOOTH)
          elseif ishape=5 then
klfo      lfo       kdepth*0.5, krate, 5                        ; LFO FOR THE PHASER (SAWTOOTH)
          elseif ishape=6 then
klfo      randomi   -kdepth*0.5, kdepth*0.5, krate*8            ; LFO FOR THE PHASER (RANDOMI SHAPE)
klfo      portk     klfo, 1/(krate*8)                           ; SMOOTH CHANGES OF DIRECTION
          elseif ishape=7 then
klfo      randomh   -kdepth*0.5, kdepth*0.5, krate              ; LFO FOR THE PHASER (RANDOMH SHAPE)
          endif
aoutL     phaser1   ainL, cpsoct((klfo+(kdepth*0.5)+kfreq)), kstages, kfback ; PHASER1 IS APPLIED TO THE INPUT AUDIO
aoutR     phaser1   ainR, cpsoct((klfo+(kdepth*0.5)+kfreq)), kstages, kfback ; PHASER1 IS APPLIED TO THE INPUT AUDIO
          xout      aoutL, aoutR                                ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          instr     1
kporttime linseg    0, 0.001, 0.05
krate     init      0.5                                         ; Rate, 0 to 14
kdepth    init      0.5                                         ; Depth, 0 to 1
kfreq     init      0.4                                         ; Frequency, 0 to 1
kfback    init      0.4                                         ; Feedback, 0 to 1
kstages   init      8                                           ; Stages, 1 to 64
klevel    init      1                                           ; Level, 0 to 1
kmix      init      0.5                                         ; Mix, 0 to 1
kshape    init      1                                           ; Shape, 1 to 7: Triangle | Sine | Square | Saw | Saw | Rand.Int | Rand.S&H

; INPUT
kinput    init      1                                           ; Input, 1 to 3: Live | Tone | Noise
          if kinput=1 then
a1        diskin2   "fox.wav", 1, 0, 1                          ; the live input
a2        =         a1
          elseif kinput=2 then
a1        vco2      0.1, 200
a2        =         a1
          else
a1        pinkish   0.1
a2        pinkish   0.1
          endif

ktrig     changed   kshape, kstages                             ; reinitialise for i-rate parms
          if ktrig=1 then
          reinit    RESTART_PHASER
          endif
RESTART_PHASER:
; aPhs1  Phaser  a1,krate,kdepth*8,(kfreq*5)+6,kstages,kfback*0.9,i(kshape) ; call UDO
; aPhs2  Phaser  a2,krate,kdepth*8,(kfreq*5)+6,kstages,kfback*0.9,i(kshape)
aPhs1, aPhs2 PhaserSt  a1, a2, krate, kdepth*8, (kfreq*5)+6, kstages, kfback*0.9, i(kshape) ; use stereo version to ensure lfo sync for random lfos

          rireturn
a1        ntrpol    a1, aPhs1, kmix                             ; wet/dry mix
a2        ntrpol    a2, aPhs2, kmix
          outs      a1* klevel, a2* klevel
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
