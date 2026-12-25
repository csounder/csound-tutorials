<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-modular-forest.csd: Modular Forest
; Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ; FROM THE LIVE CODE LIBRARY (csound-live-code, Steven Yi): only what this piece uses

gk_tempo  init      120

gk_clock_internal init      1

gk_clock_tick init      -1

gk_now    init      0

          instr     Clock                          ; our clock
; ; tick at 1/16th note
kspeed    init      1                              ; Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60   ; frequency of 16th note
kdur      =         1 / kfreq                      ; duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr  ; step size in quarter notes per buffer
kstep16th =         kfreq / kr                     ; step size in 16th notes per buffer
gk_now    +=        kstep                          ; advance beat clock
gk_clock_internal +=        kstep16th              ; advance 16th note clock

; checks if next buffer will be one where clock will
; trigger.  If so, then schedule event for time 0
; which will get processed next buffer.
          if(gk_clock_internal + kstep16th >= 1.0 ) then
gk_clock_internal -=        1.0
gk_clock_tick +=        1
          endif
          endin

          opcode    xchnset, 0, Si
SchanName, ival xin
Sinit     =         sprintf("%s_initialized", SchanName)
          chnset(1, Sinit)
          chnset(ival, SchanName)
          endop

          opcode    xchan, i, Si
SchanName, initVal xin

Sinit     =         sprintf("%s_initialized", SchanName)
          if(chnget:i(Sinit) == 0) then
          chnset(1, Sinit)
          chnset(initVal, SchanName)
          endif
          xout      chnget:i(SchanName)
          endop

          opcode    xchan, k, Si
SchanName, initVal xin

Sinit     =         sprintf("%s_initialized", SchanName)
          if(chnget:i(SchanName) == 0) then
          chnset(1, Sinit)
          chnset(initVal, SchanName)
          endif
          xout      chnget:k(SchanName)
          endop

          opcode    oscil, k, kk[]
kfreq, kin[] xin
ilen      =         lenarray(kin)
kphs      =         phasor:k(kfreq)
kout      =         kin[int(kphs * ilen) % ilen]
          xout      kout
          endop

          instr     KillImpl
Sinstr    =         p4
          if (nstrnum(Sinstr) > 0) then
          turnoff2(Sinstr, 0, 0)
          endif
          turnoff
          endin

          opcode    kill, 0, S
Sinstr    xin
          schedule("KillImpl", 0, 0.01, Sinstr)
          endop

          opcode    start, 0, S
Sinstr    xin

          if (nstrnum(Sinstr) > 0) then
          kill(Sinstr)
          schedule(Sinstr, ksmps / sr,-1)
          endif
          endop

ga_sbus[] init      16, 2

; Mix two audio signals into stereo bus at given index
          opcode    sbus_mix, 0, iaa
ibus, al, ar xin
ga_sbus[ibus][0] =         ga_sbus[ibus][0] + al
ga_sbus[ibus][1] =         ga_sbus[ibus][1] + ar
          endop

; Clear audio signals from bus channel
          opcode    sbus_clear, 0, i
ibus      xin
aclear    init      0
ga_sbus[ibus][0] =         aclear
ga_sbus[ibus][1] =         aclear
          endop

; Read audio signals from bus channel
          opcode    sbus_read, aa, i
ibus      xin
aclear    init      0
al        =         ga_sbus[ibus][0]
ar        =         ga_sbus[ibus][1]
          xout      al, ar
          endop

gi_reverb_mixer_on init      0

          instr     ReverbMixer
kwet      init      1                              ; Reverb, 0 to 2

gi_reverb_mixer_on init      1

; ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.7), xchan:k("Reverb.cut", 12000)

kamp      =         xchan:k("Mix.amp", 1.0)

a1        =         tanh(a1 + al * kwet) * kamp
a2        =         tanh(a2 + ar * kwet) * kamp

          outs      a1*2.4, a2*2.4

          sbus_clear(0)
          sbus_clear(1)
          endin

          opcode    pan_verb_mix, 0, akk
asig, kpan, krvb xin
; ; Panning and send to mixer
al, ar    pan2      asig, kpan

          if(gi_reverb_mixer_on == 1) then
          sbus_mix(0, al, ar)
          sbus_mix(1, al * krvb, ar * krvb)
          else
          outs      al*2.4, ar*2.4
          endif
          endop

; Set a channel value at a given time. p4=ChannelName, p5=value
          instr     ChnSet
Schan     =         p4
ival      =         p5
          chnset(ival, Schan)
          endin

          instr     FadeOutMix
kauto     =         ampdbfs:k(line:k(0, p3, -60))
          chnset(kauto, "Mix.amp")
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

; ; THE PIECE

; ; Author: Steven Yi
; ; Date: 2020.11.21
; ; Description: Modular Forest

          instr     Syn1

ifreq     =         400
iamp      =         ampdbfs(-12)

kfreq     =         ifreq * oscil(3.7, array(1, 2, 3))
kfreq     =         port(kfreq, 0.001)

asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp * .5, kfreq * 2, 10)

kcut      =         lfo(3, lfo(2, .1) + 2.1) + lfo(1, 0.177) + lfo(2, 7)

kcut      =         cpsoct(limit(kcut + 7, 4.4, 14))

asig      =         zdf_ladder(asig, kcut, 2)

          pan_verb_mix(asig, 0.5, 0.4)
          endin

          start("Syn1")

          instr     Syn2

ifreq     =         300
iamp      =         ampdbfs(-12)

kfreq     =         ifreq * oscil(5, array(1, 2, 1, 2, 4))

kspace    =         lfo(.02, .1) + 1

asig      =         vco2(iamp, kfreq, 10)
asig      +=        vco2(iamp, kfreq * 1.001423424 * kspace)
asig      +=        vco2(iamp * .5, kfreq * 2.001423424 * kspace)

kcut      =         lfo(3, lfo(0.3, .2) + .4) + lfo(1, 0.377) + lfo(2, 3)

kcut      =         cpsoct(limit(kcut + 7, 4.4, 14))

asig      =         zdf_ladder(asig, kcut, 2)

asig      *=        .4

; asig *= lfo(0.5, .25) + 0.5

          pan_verb_mix(asig, 0.8, 0.4)
          endin

          start("Syn2")

          instr     Syn3

ifreq     =         450
iamp      =         ampdbfs(-12)

kfreq     =         ifreq * oscil(2, array(1, 2, 3, 4))

asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp * 0.25, kfreq * 2, 12)

kcut      =         lfo(3, lfo(0.2, .1) + .3) + lfo(1, 0.277) + lfo(2, 3.254)

kcut      =         cpsoct(limit(kcut + 7, 4.4, 14))

asig      =         zdf_ladder(asig, kcut, 2)

; asig *= lfo(0.5, .25) + 0.5

asig      *=        0.5

          pan_verb_mix(asig, 0.2, 0.4)
          endin

          start("Syn3")
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
