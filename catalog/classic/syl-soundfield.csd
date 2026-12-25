<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-soundfield.csd: SoundField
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

          outs      a1, a2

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
          outs      al, ar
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

; Author: Steven Yi
; Date: 2024-06-07
; Description: sketch using 2-osc subtractive synth with 50% keyboard tracking
; and env for swelling

          xchnset("Reverb.fb", 0.96)

          instr     S1
ioct      =         octcps(p4)

irel      =         8

; ; two saw oscillators slightly detuned
asig      =         vco2(p5, p4)
asig      +=        vco2(p5, p4 * semitone(random:i(.023, .05)))
asig      *=        0.5
aenv      =         transegr:a(0, 4, 0, 1, irel, -4.2, 0, irel, -4.2, 0)

; ; oct value: 50% keyboard tracking + base 4 + aenv modulation between 1-2 octaves
asig      =         zdf_2pole(asig, cpsoct((aenv * random:i(1, 2)) + 4 + (ioct * .5)), 1)

; ; extra env for declicking
asig      *=        linen:a(1, 0.01, p3 + irel, .01)

          pan_verb_mix(asig, random:i(0, 1), 0.05)
          endin

          instr     Main
          schedule("S1", 0, 10, in_scale(int(random:i(-2, 1)), random:i(0, 11)), ampdbfs(random:i(-20, -12)))
          if (times:i() < 32) then
          schedule(p1, random:i(0.25, 3), 0)
          endif
          endin

          schedule("Main", 0, 0)
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
