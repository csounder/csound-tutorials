<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-feedback-reverb-2.csd: Feedback Reverb Practice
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

gi_scale_minor[] =         array(0, 2, 3, 5, 7, 8, 10)

gi_cur_scale[] =         gi_scale_minor

gi_scale_base =         60

          opcode    in_scale, i, ii
ioct, idegree xin

ibase     =         gi_scale_base + (ioct * 12)

idegrees  =         lenarray(gi_cur_scale)

ioct      =         int(idegree / idegrees)
indx      =         idegree % idegrees

          if(indx < 0) then
ioct      -=        1
indx      +=        idegrees
          endif

          xout      cpsmidinn(ibase + (ioct * 12) + gi_cur_scale[int(indx)])
          endop

          opcode    in_scale, k, kk
koct, kdegree xin

kbase     =         gi_scale_base + (koct * 12)

idegrees  =         lenarray(gi_cur_scale)

koct      =         int(kdegree / idegrees)
kndx      =         kdegree % idegrees

          if(kndx < 0) then
koct      -=        1
kndx      +=        idegrees
          endif

          xout      cpsmidinn(kbase + (koct * 12) + gi_cur_scale[int(kndx)])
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

          outs      a1*3.8, a2*3.8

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
          outs      al*3.8, ar*3.8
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

          instr     Sub4
asig      =         vco2(0.5, p4 * 2)
asig      +=        vco2(0.5, p4 * 2.01, 10)
asig      +=        vco2(1, p4, 10)
asig      +=        vco2(1, p4 * 0.99)
itarget   =         p4 * 2
asig      =         zdf_ladder(asig, expseg(20000, 0.15, itarget, 0.1, itarget), 5)
asig      =         declick(asig) * p5 * 0.15
          pan_verb_mix(asig, xchan:i("Sub4.pan", 0.5), xchan:i("Sub4.rvb", chnget:i("rvb.default")))
          endin

; SynthBrass subtractive synth
          instr     SynBrass
ipch      =         p4

asig      =         vco2(0.25, ipch)
asig      +=        vco2(0.25, ipch * 2.00)
asig      =         zdf_ladder(asig, expseg(12000, 0.25, 500, 0.05, 500), 4)
asig      =         declick(asig * p5)

          pan_verb_mix(asig, xchan:i("SynBrass.pan", 0.5), xchan:i("SynBrass.rvb", chnget:i("rvb.default")))
          endin

          instr     VoxHumana
ipch      =         p4
iamp      =         p5
aenv      =         transegr:a(0, 0.453, 1, 1.0, 2.242, -1, 0)

klfo_pulse_width =         lfo(0.125, 5.72, 1)
klfo_saw  =         lfo(0.021, 5.04, 1)
klfo_pulse =         lfo(0.013, 3.5, 1)

asaw      =         vco2(iamp, ipch * (1 + klfo_saw))
apulse    =         vco2(iamp, ipch * (1.00004 + klfo_pulse), 2, 0.625 + klfo_pulse_width)

aout      =         sum(asaw, apulse) * 0.0625 * aenv

ikeyfollow =         1 + exp( (ipch - 50) / 10000)

aout      =         butterlp(aout, 1986 * ikeyfollow)

          pan_verb_mix(aout, xchan:i("VoxHumana.pan", 0.5), xchan:i("VoxHumana.rvb", chnget:i("rvb.default")))
          endin

; Simple Sine-wave instrument with exponential envelope
          instr     Sine
asig      =         oscili(p5, p4)
asig      *=        expseg:a(0.1, 0.001, 1, 0.1, 0.001, p3, 0.001)
          pan_verb_mix(asig, xchan:i("Sine.pan", 0.5), xchan:i("Sine.rvb", chnget:i("rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

; ; THE PIECE

; Author: Steven Yi
; Title: FBReverb practice
; Date: 2019-06-10

          schedule("Sub4", 0, 4, in_scale(0, rand(array(0,2,4,6))), ampdbfs(-12))

          chnset(0.5, "VoxHumana.rvb")

          instr     R1
ibase     =         rand(array(0, 2, 4, 7))
Sinstr    =         rand(fillarray("VoxHumana"))
          schedule(Sinstr, 0, 3, in_scale(-1, -2 + ibase), ampdbfs(-9))
          schedule(Sinstr, 0, 3, in_scale(1, -2 + ibase), ampdbfs(-9))
          if (times:i() < 32) then
          schedule(p1, p3 * rand(array(1,2,4)), p3)
          endif
          endin

          instr     R2
          if(p4 < p6) then
          schedule("SynBrass", 0, p3, in_scale(p5, p4), ampdbfs(-12 - p4))
          schedule("SynBrass", 0, p3, in_scale(p5, p4 + 4), ampdbfs(-12 - p4))
          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 + 2, p5, p6)
          endif
          endif
          endin

          chnset(random:i(0.2, 0.8), "SynBrass.pan")
          schedule("R2", 0, random:i(0.3, 0.20), rand(array(-2, -4, 0,2,4)), rand(array(-1, 0,1)), random:i(24, 12))

          schedule("R1", 0, 2.7)
          schedule("Sine", 0, 4, in_scale(1, rand(array(0,2,4,6))), ampdbfs(-18))
</CsInstruments>
<CsScore>
i "FBReverbMixer" 0  36
i "Clock"         0  36
i "FadeOutMix"    30 6
e 36
</CsScore>
</CsoundSynthesizer>
