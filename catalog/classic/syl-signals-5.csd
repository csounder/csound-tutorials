<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syl-signals-5.csd: Signals 5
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

; Stops a running named instrument, allowing for release segments to operate.
          opcode    stop, 0, S
Sinstr    xin

          if (nstrnum(Sinstr) > 0) then
          schedule(-nstrnum(Sinstr), 0, 0)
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

          outs      a1*2.6, a2*2.6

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
          outs      al*2.6, ar*2.6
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
; ; Title: Signals 5
; ; 2019-05-02

          instr     S1

ifreq     =         440
iclock    =         1

asig      =         vco2(0.1, ifreq)
asig      +=        vco2(0.1, ifreq * 2)

asig      *=        lfo(0.25, iclock, 2) + 0.5
asig      *=        lfo(0.25, iclock * 3, 2) + 0.75

asig      *=        linsegr(0, 0.1, 1, 0.1, 0)

          pan_verb_mix(asig, 0.5, 0.2)

          endin

          start("S1")

          instr     B1

ifreq     =         in_scale(-2, 0)
iclock    =         1

asig      =         vco2(0.1, ifreq, 10)

asig      *=        vco2(0.5, 0.1, 10) + 0.5

asig      *=        linsegr(0, 0.1, 1, 0.1, 0)

          pan_verb_mix(asig, 0.5, 0.2)

          endin

          start("S1")
          stop("B1")

          instr     S2

kfreq     =         lfo(1000, 0.2) + 1200
iclock    =         3

asig      =         vco2(0.1, kfreq)
asig      +=        vco2(0.1, kfreq * 1.5)

asig      *=        lfo(0.25, iclock, 2) + 0.5
asig      *=        lfo(0.25, iclock * 3, 2) + 0.75

asig      *=        lfo(0.5, 0.1, 1) + 0.5

asig      *=        linsegr(0, 0.1, 1, 0.1, 0)

          pan_verb_mix(asig, 0.7, 0.2)

          endin

          start("S2")

          instr     S3

kfreq     =         lfo(2000, 0.2) + 2400
iclock    =         4.2839384797

asig      =         vco2(0.1, kfreq)
asig      +=        vco2(0.1, kfreq * 1.5)

asig      *=        lfo(0.25, iclock, 2) + 0.5
asig      *=        lfo(0.25, iclock * 3, 2) + 0.75

asig      *=        lfo(0.5, 0.11, 1) + 0.5

asig      *=        linsegr(0, 0.1, 1, 0.1, 0)

          pan_verb_mix(asig, 0.3, 0.2)

          endin

          start("S3")

          instr     S4

ifreq     =         200
iclock    =         3.78734

asig      =         vco2(0.1, ifreq)
asig      +=        vco2(0.1, ifreq * 2)

asig      *=        lfo(0.25, iclock, 2) + 0.5
asig      *=        lfo(0.25, iclock * 2, 2) + 0.75

asig      *=        0.4
asig      *=        linsegr(0, 0.1, 1, 0.1, 0)

          pan_verb_mix(asig, 0.5, 0.2)

          endin

          start("S4")

          instr     S5
asig      =         random:a(-1, 1)
ifreq     =         300

a1        =         zdf_2pole(asig, ifreq, 10, 3)
a1        +=        zdf_2pole(asig, ifreq * 2, 10, 3) * 0.2
a1        +=        zdf_2pole(asig, ifreq * 4, 10, 3) * 0.1
asig      =         a1

asig      *=        lfo(0.5, 4.545, 2) + 0.5
asig      *=        lfo(0.3, 0.05, 1) + 0.7
asig      *=        2

          pan_verb_mix(asig, 0.5, 0.3)
          endin

          start("S5")
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
