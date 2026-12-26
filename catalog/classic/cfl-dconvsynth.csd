<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-dconvsynth.csd: Direct Convolution Synth
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gift1     ftgen     1, 0, 32, -2, 0.5, 0.564398, 0.626921, 0.685768, 0.739277, 0.785993, 0.82472, 0.854571, 0.875, \
                      0.823321, 0.76222, 0.692243, 0.614277, 0.529518, 0.439421, 0.345648, -0.25, -0.345648, \
                      -0.439421, -0.529518, -0.614277, -0.692243, -0.76222, -0.823321, -0.875, -0.854571, -0.82472, \
                      -0.785992, -0.739277, -0.685768, -0.626921, -0.564398

gkactive  init      0

          instr     1
; voice stealing
kpolyphony init      8     ; Polyphony, 1 to 18

          if active:i(1)>8 then
          turnoff
          endif

kgain_    init      -12    ; Amplitude gain, -96 to 0
kgain     =         kgain_
kgain     =         ampdbfs(kgain)
iampvel   =         1*p5/127
iatk      =         0.05   ; Amplitude attack, 0.002 to 8
idcy      =         0.002  ; Amplitude decay, 0.002 to 8
isus      =         1      ; Amplitude sustain, 0 to 1
irel      =         0.5    ; Amplitude release, 0.008 to 8
aampenv   madsr     iatk, idcy, isus, irel
kamp      =         kgain * iampvel * .06

ifrq      =         cpsmidinn(p4)
kpchbnd   init      0

ipbrng    =         2      ; Pitchbend range, 0 to 12
kfrq      =         ifrq * powoftwo(kpchbnd * ipbrng / 12)

istereo   =         0      ; Toggle 3, 0 to 1
iLPFswitch =         0     ; Toggle, 0 to 1
kbandwidth init      10    ; Bandpass bandwidth, 1 to 20000

          if istereo == 0 then
asig      rand      kamp
          if iLPFswitch == 1 then
asig      resonr    asig, kfrq, kbandwidth
asig      =         asig * exp(kbandwidth/6000) * .025
          endif
asig      dconv     asig, 32, 1
asig      =         asig * aampenv
asigL     =         asig
asigR     =         asig
          else
asigL     rand      kamp, 1
asigR     rand      kamp, 2
          if iLPFswitch == 1 then
asigL     resonr    asigL, kfrq, kbandwidth
asigR     resonr    asigR, kfrq, kbandwidth
asigL     =         asigL * exp(kbandwidth/6000) * .025
asigR     =         asigR * exp(kbandwidth/6000) * .025
          endif
asigL     dconv     asigL, 32, 1
asigR     dconv     asigR, 32, 1
asigL     =         asigL * aampenv
asigR     =         asigR * aampenv
          endif

asigL     clip      asigL, 1, .9
asigR     clip      asigR, 1, .9

          outs      asigL*4.7, asigR*4.7

          endin
</CsInstruments>
<CsScore>
t 0 60  ; BPM
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
