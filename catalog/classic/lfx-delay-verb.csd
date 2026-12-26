<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; lfx-delay-verb.csd: LiveFX 13: Reverb into a Feedback Delay
; Richard Boulanger. From The Csound Catalog: CsoundMeta: Live Effects. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

          instr     Input
kInputGain init      1           ; Input gain, 0 to 1
kDelayLvl init      0.9          ; Delay: Delay, 0 to 1

; audio input
aL        diskin2   "fox.wav", 1, 0, 1 ; in place of the live input
aR        =         aL

aL        =         aL * kInputGain
aR        =         aR * kInputGain

afbL      =         aL * kInputGain
afbR      =         aR * kInputGain

ga1       +=        afbL * kDelayLvl
ga2       +=        afbR * kDelayLvl

          endin

          instr     FBReverbMixer ; after Steven Yi
kDryWet   init      0.96         ; Dry/wet, 0 to 1
kDelayLvl init      0.9          ; Delay: Delay, 0 to 1
kDelayTimeL init      600        ; Delay: Time left, 200 to 3000
kDelayFbL init      0.9          ; Delay: Feedback left, 0.5 to 0.99
kDelayTimeR init      700        ; Delay: Time right, 200 to 3000
kDelayFbR init      0.9          ; Delay: Feedback right, 0.5 to 0.99
kVerbLvl  init      0.95         ; Reverb: Reverb, 0 to 1
kVerbSize init      0.9          ; Reverb: Size, 0.2 to 1
kVerbDamp init      10000        ; Reverb: Damp, 100 to 12000
          denorm    ga1, ga2

afb0      init      0
afb1      init      0

ktrigLa   changed   kDelayFbL
          if ktrigLa=1 then
kfb_amtL  =         kDelayFbL    ; feedback amount
          reinit    UPDATE
          endif

ktrigLb   changed   kDelayTimeL
          if ktrigLb=1 then
kfb_durL  =         kDelayTimeL  ; time in ms
          reinit    UPDATE
          endif

ktrigRa   changed   kDelayFbR
          if ktrigRa=1 then
kfb_amtR  =         kDelayFbR    ; feedback amount
          reinit    UPDATE
          endif

ktrigRb   changed   kDelayTimeR
          if ktrigRb=1 then
kfb_durR  =         kDelayTimeR  ; time in ms
          reinit    UPDATE
          endif

; ; dry and reverb send signals
al, ar    reverbsc  ga1 * kVerbLvl, ga2 * kVerbLvl, kVerbSize, kVerbDamp

a1        =         tanh(al)
a2        =         tanh(ar)

a1        +=        afb0
a2        +=        afb1

kfb_amtL  =         kDelayFbL    ; feedback amount
kfb_durL  =         kDelayTimeL  ; time in ms
kfb_durL  portk     kfb_durL, .5
kfb_amtR  =         kDelayFbR    ; feedback amount
kfb_durR  =         kDelayTimeR  ; time in ms
kfb_durR  portk     kfb_durR, .5

afb0      =         vdelay(a1 * kfb_amtL, kfb_durL, 10000)
afb1      =         vdelay(a2 * kfb_amtR, kfb_durR, 10000)

UPDATE:
a1        *=        kDelayLvl
a2        *=        kDelayLvl

a1        clip      a1, 1, .99
a2        clip      a2, 1, .99

amixL     ntrpol    ga1, a1, kDryWet
amixR     ntrpol    ga2, a2, kDryWet

          outs      amixL*.88, amixR*.88

          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i "Input"         0 24
i "FBReverbMixer" 0 24
e
</CsScore>
</CsoundSynthesizer>
