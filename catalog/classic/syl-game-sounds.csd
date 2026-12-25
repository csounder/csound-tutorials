<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-game-sounds.csd: Game Sounds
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

          instr     Clock                                       ; our clock
; ; tick at 1/16th note
kspeed    init      1                                           ; Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60                ; frequency of 16th note
kdur      =         1 / kfreq                                   ; duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr               ; step size in quarter notes per buffer
kstep16th =         kfreq / kr                                  ; step size in 16th notes per buffer
gk_now    +=        kstep                                       ; advance beat clock
gk_clock_internal +=        kstep16th                           ; advance 16th note clock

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
kwet      init      1                                           ; Reverb, 0 to 2

gi_reverb_mixer_on init      1

; ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.7), xchan:k("Reverb.cut", 12000)

kamp      =         xchan:k("Mix.amp", 1.0)

a1        =         tanh(a1 + al * kwet) * kamp
a2        =         tanh(a2 + ar * kwet) * kamp

          outs      a1*.87, a2*.87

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
          outs      al*.87, ar*.87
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
; ; Description: Game Sounds
; ; Date: 2020.01.26

          instr     S1
asig      =         random:a(-1, 1) * 0.4
asig      *=        expseg:a(1, p3 * 0.5, 0.0001, p3, 0.001)
asig      =         zdf_2pole(asig, oscili:a(2000, 15) + 2200, 2, 2)

a1        =         foscili(0.5, 800, 1, 1.73, expon(5, p3, 1)) * expon(1, p3, 0.001)
a1        +=        foscili(0.5, 1100, 1, 2.73, expon(5, p3, 1)) * expon(1, p3, 0.001)
a1        +=        vco2(0.4, 60, 10)
asig      +=        zdf_ladder(a1, cpsoct(expseg:a(13, 0.2, 5, p3, 4)), 0.5)

          pan_verb_mix(asig, 0.5, 0.1)
          endin

          instr     S2
asig      =         vco2(0.25, cpsoct(line(9, p3, 10)), 10)
asig      +=        vco2(0.25, 2 * cpsoct(line(9, p3, 10)), 12)
asig      *=        oscili(0.5, 100)
          pan_verb_mix(asig, 0.5, 0.1)
          endin

          instr     S3
asig      =         random:a(-1, 1) * expon(0.4, p3, 0.001)
a1        =         reson(asig, 177, 400) * 0.5
a1        +=        reson(asig, 300, 200) * 0.25
a1        +=        reson(asig, 60, 600)  * 0.5

asig      +=        a1

ival      =         random:i(400, 800)

asig      =         zdf_ladder(asig, cpsoct(linseg(8, p3, 4)), 0.5) * 0.3
asig      +=        oscili(0.75, 880) * oscili(1, 30) * expon(1, p3, 0.001) ; * oscili(1, 0.5/ p3)
asig      +=        oscili(2, randh(ival * 0.5, 16) + ival) * expon(1, p3, 0.001) ; * oscili(1, 0.5/ p3)

asig      *=        0.4

          pan_verb_mix(asig, 0.5, 0.1)
          endin

          schedule("S1", 0, 1)
          schedule("S2", 0, 1)
          schedule("S3", 0, 3)
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
