<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-signals-3.csd: Signals 3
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

gi_reverb_mixer_on init      1
          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

; ; THE PIECE

; ; Author: Steven Yi
; ; Title: Signals 3
; ; 2019-03-09

          instr     Mixer
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Mixer.fb", 0.8), xchan:k("Mixer.cut", 8000)
kfade     =         xchan:k("Mix.amp", 1)          ; the fade at the end
          outs      ((a1 + al) * kfade)*.88, ((a2 + ar) * kfade)*.88

          sbus_clear(0)
          sbus_clear(1)

          endin

          instr     S1
asig      =         vco2(ampdbfs(-12), 300)
asig      =         zdf_ladder(asig, 4000 + lfo(3000, 1/7), 11)

asig      *=        vco2(0.5, 1 / (5 + lfo(4, 1/10)), 10) + 0.5
asig      *=        vco2(0.5, (7.2 + lfo(3, 1/11)), 10) + 0.5
asig      *=        vco2(0.5, 3.32, 10) + 0.5

irvb      =         ampdbfs(-8)

al, ar    pan2      asig, 0.25

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S1")

          instr     S2
asig      =         vco2(ampdbfs(-12), 150)
asig      +=        vco2(ampdbfs(-15), 300, 10)

asig      =         zdf_ladder(asig, 2000 + lfo(1500, 1/7), 11)

asig      *=        vco2(0.5, 1 / (5 + lfo(3, 1/10)), 10) + 0.5
asig      *=        vco2(0.5, (7.2 + lfo(3, 1/11)), 10) + 0.5
asig      *=        vco2(0.5, 8.32, 10) + 0.5

irvb      =         ampdbfs(-8)

al, ar    pan2      asig, 0.5

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S2")

          instr     S3
asig      =         vco2(ampdbfs(-9), 60, 10)

asig      =         zdf_ladder(asig, lfo(5000, 1/10, 1) + 6000, .5)

asig      *=        vco2(0.5, 1/2, 10) + 0.5

asig      *=        oscil(1/2, array(1, 0, 1, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0))

irvb      =         ampdbfs(-8)

al, ar    pan2      asig, 0.6

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S3")

          instr     S4

kfreq     =         cpsmidinn(oscil(1/2, array(72, 74, 71, 70, 70)))

asig      =         vco2(ampdbfs(-18), kfreq, 10)

asig      =         zdf_ladder(asig, lfo(5000, 1/10, 1) + 6000, .5)

asig      *=        vco2(0.5, 1/2, 10) + 0.5

irvb      =         ampdbfs(-8)

al, ar    pan2      asig, 0.8

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S4")

          instr     S5
asig      =         vco2(0.1, 3000)
asig      +=        vco2(0.1, 3017)

asig      =         zdf_ladder(asig, phasor(1/8) * 8000 + 20, 5)

          sbus_mix(0, asig, asig)

          endin

          start("S5")

          instr     S6
ipch      =         cps2pch(7.3, 12)
asig      =         vco2(0.1, ipch)
asig      +=        vco2(0.1, ipch * 1.01)

asig      =         zdf_ladder(asig, phasor(1/7) * 8000 + 20, 5)

          sbus_mix(0, asig, asig)

          endin

          start("S6")
</CsInstruments>
<CsScore>
i "Mixer"      0  36
i "Clock"      0  36
i "FadeOutMix" 30 6
e 36
</CsScore>
</CsoundSynthesizer>
