<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-feedback-reverb.csd: Feedback Reverb Study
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

; Returns random item from karray.
          opcode    rand, i, k[]
kvals[]   xin
indx      =         int(random(0, lenarray(kvals)))
ival      =         i(kvals, indx)
          xout      ival
          endop

; Returns random item from String array.
          opcode    rand, S, S[]
Svals[]   xin
indx      =         int(random(0, lenarray(Svals)))
Sval      =         Svals[indx]
          xout      Sval
          endop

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

; Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
          opcode    declick, a, a
ain       xin
aenv      =         linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
          xout      ain * aenv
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

          instr     FBReverbMixer
kwet      init      1                              ; Reverb, 0 to 2
al, ar    sbus_read 0

afb0      init      0
afb1      init      0

gi_reverb_mixer_on init      1

; ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.7), xchan:k("Reverb.cut", 12000)

a1        =         tanh(a1 + al * kwet + afb0)
a2        =         tanh(a2 + ar * kwet + afb1)

kfb_amt   =         xchan:k("FB.amt", 0.9)
kfb_dur   =         xchan:k("FB.dur", 4.2) * 1000  ; time in ms

afb0      =         vdelay(a1 * kfb_amt, kfb_dur, 10000)
afb1      =         vdelay(a2 * kfb_amt, kfb_dur, 10000)

kamp      =         xchan:k("Mix.amp", 1.0)
a1        *=        kamp
a2        *=        kamp

          outs      a1*4.3, a2*4.3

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
          outs      al*4.3, ar*4.3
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

; Pluck sound using impulses, noise, and waveguides
          instr     Plk
asig      =         mpulse(p5, 1 / p4)
asig      +=        random:a(-0.1, 0.1) * expseg(p5, 0.02, 0.001, p3, 0.001)

aout      wguide1   asig, 1/ p4, 10000, 0.8
aout      +=        wguide1(asig, 1/ (2 * p4), 12000, 0.6)

aout      =         K35_hpf(aout, p4, 0.5)
aout      =         zdf_ladder(aout, expon(10000, p3, 100), 3)
aout      =         dcblock2(aout)

asig      =         declick(aout)

          pan_verb_mix(asig, xchan:i("Plk.pan", 0.5), xchan:i("Plk.rvb", chnget:i("rvb.default")))
          endin

; Organ sound based on M1 Organ 2 patch
          instr     Organ2
asig      =         vco2(1, p4, 4, 0.25)
asig      +=        vco2(0.8, p4 * 2, 12)
asig      +=        vco2(0.3, p4 * 3, 10)

icutStart =         limit:i(xchan:i("Organ2.cut", 2000), 40, sr * 1/2)
icutEnd   =         limit:i(xchan:i("Organ2.cutEnd", 500), 40, sr * 1/2)
asig      =         zdf_ladder(asig, expseg(icutStart, 0.08, icutEnd, p3, icutEnd), 2)

asig      *=        p5 * 0.67
asig      =         declick(asig)

          pan_verb_mix(asig, xchan:i("Organ2.pan", 0.5), xchan:i("Organ2.rvb", chnget:i("rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

; ; THE PIECE

; Author: Steven Yi
; Title: Feedback Reverb Study
; Date: 2019.06.02

          instr     R1
ipch      =         p5 + 2
          chnset(random:i(0.1, 0.9), "Plk.pan")
          schedule("Plk", 0, 0.3, cpsmidinn(60 + ipch), ampdbfs(-15))
          if(p4 - 1 >= 0) then
          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 - 1, ipch)
          endif
          endif
          endin

          chnset(0.9, "Plk.rvb")
          schedule("R1", 0, 0.05, 3, random:i(-10, 10))

          schedule("Organ2", 0, 7, cpsmidinn(48 + rand(array(0,2,4,6,8))), ampdbfs(-12))
</CsInstruments>
<CsScore>
i "FBReverbMixer" 0  36
i "Clock"         0  36
i "FadeOutMix"    30 6
e 36
</CsScore>
</CsoundSynthesizer>
