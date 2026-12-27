<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-tuned-trio.csd: A Trio from One Voice
; Unknown author. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giMajor   ftgen     3, 0, 8, -2, 0, 2, 4, 5, 7, 9, 11, 12
giMinor   ftgen     4, 0, 8, -2, 0, 2, 3, 5, 7, 8, 10, 12
          opcode    PitchShifter, a, akki
asig, kpitch, kfor, iff xin
fsig      pvsanal   asig, iff, iff/8, iff, 1
fsig2     pvscale   fsig, kpitch, kfor
aout      pvsynth   fsig2
          xout      aout
          endop

          opcode    Autotune, a, akkkki

imin      =         220
iwtype    =         1
ibase     =         440
ibasemidi =         69

asig, ksm, kfn, ktrans, kbypass, ifftsize xin

fsig      pvsanal   asig, ifftsize, ifftsize / 8, ifftsize, iwtype ;
kfr, kamp pvspitch  fsig, 0.03           ;
; kfr, kamp pitchamdf asig, imin, imin*4

          if (kfr > 10) kgoto ok
kfr       =         440
ok:

ktemp     =         12 * (log(kfr / ibase) / log(2)) + ibasemidi

kmidi     =         round(ktemp)

kpos      init      0
test:
knote     tablekt   kpos, kfn            ; get a pitch class
ktest     =         kmidi % 12           ; note mod 12
knote     =         (knote+ktrans) % 12
          if ktest == knote kgoto next   ; test if note matches pitch class + transposition
kpos      =         kpos + 1             ; increment table pos
          if kpos >= 7 kgoto shift       ; if more than our pitch class set we need to shift it
          kgoto test                     ; loop back

shift:
          if (ktemp >= kmidi) kgoto plus
kmidi     =         kmidi - 1
          kgoto next
plus:
kmidi     =         kmidi + 1

next:
kpos      =         0

ktarget   =         ibase * (2 ^ ((kmidi - ibasemidi) / 12))
kratio    =         ktarget/kfr
kratioport portk     kratio, ksm, ibase

fauto     pvscale   fsig, kratioport, 1  ; transpose it

          if kbypass == 0 then
aout      pvsynth   fauto
          else
aout      =         asig
          endif
          xout      aout
          endop

          instr     1
kPitch    init      0                    ; Pitch in semitones, -12 to 12
kInt1     init      4                    ; Second voice in semitones, -12 to 12
kInt2     init      7                    ; Third voice in semitones, -12 to 12
kForm     init      1                    ; Keep the formants, 0 to 2: no|yes|another way
kScale    init      0                    ; Scale, 0 to 1: major|minor
kTrans    init      0                    ; Key, 0 to 11: C|C sharp|D|E flat|E|F|F sharp|G|A flat|A|B flat|B
kSmooth   init      .02                  ; Glide in seconds, 0.001 to 0.2
k1        init      .8                   ; Level of the first voice, 0 to 1
k2        init      .6                   ; Level of the second voice, 0 to 1
k3        init      .6                   ; Level of the third voice, 0 to 1
kRvb      init      .3                   ; Reverb, 0 to 1
ain       diskin2   "sing.wav", 1, 0, 1  ; the live input
kp        =         semitone(kPitch)
ain1      PitchShifter ain, kp, kForm, 1024
ain2      PitchShifter ain, kp*semitone(kInt1), kForm, 1024
ain3      PitchShifter ain, kp*semitone(kInt2), kForm, 1024
aout1     Autotune  ain1, kSmooth, kScale+3, kTrans, 0, 1024
aout2     Autotune  ain2, kSmooth, kScale+3, kTrans, 0, 1024
aout3     Autotune  ain3, kSmooth, kScale+3, kTrans, 0, 1024
amix      =         (aout1*k1+aout2*k2+aout3*k3)*.6
aL, aR    freeverb  amix, amix, .7, .5
          outs      (amix+aL*kRvb)*2.6, (amix+aR*kRvb)*2.6
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
