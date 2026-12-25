<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-voices-modern.csd: Voices
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; FROM THE LIVE CODE LIBRARY (csound-live-code, Steven Yi): only what this piece uses

gk_tempo  init      120

gk_clock_internal init      1

gk_clock_tick init      -1

gk_now    init      0

          instr     Clock                          // our clock
// ; tick at 1/16th note
kspeed    init      1                              // Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60   // frequency of 16th note
kdur      =         1 / kfreq                      // duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr  // step size in quarter notes per buffer
kstep16th =         kfreq / kr                     // step size in 16th notes per buffer
gk_now    +=        kstep                          // advance beat clock
gk_clock_internal +=        kstep16th              // advance 16th note clock

// checks if next buffer will be one where clock will
// trigger.  If so, then schedule event for time 0
// which will get processed next buffer.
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

          opcode    from_root, i, ii
ioct, ipc xin
ival      =         gi_scale_base + (ioct * 12) + ipc
          xout      cpsmidinn(ival)
          endop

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

ga_sbus[] init      16, 2

// Mix two audio signals into stereo bus at given index
          opcode    sbus_mix, 0, iaa
ibus, al, ar xin
ga_sbus[ibus][0] =         ga_sbus[ibus][0] + al
ga_sbus[ibus][1] =         ga_sbus[ibus][1] + ar
          endop

// Clear audio signals from bus channel
          opcode    sbus_clear, 0, i
ibus      xin
aclear    init      0
ga_sbus[ibus][0] =         aclear
ga_sbus[ibus][1] =         aclear
          endop

// Read audio signals from bus channel
          opcode    sbus_read, aa, i
ibus      xin
aclear    init      0
al        =         ga_sbus[ibus][0]
ar        =         ga_sbus[ibus][1]
          xout      al, ar
          endop

// Set a channel value at a given time. p4=ChannelName, p5=value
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

// ; THE PIECE

// ; Author: Steven Yi
// ; Title: Voices
// ; 2019-03-19

          instr     Mixer
// ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.8), xchan:k("Reverb.cut", 12000)

a1        =         tanh(a1 + al)
a2        =         tanh(a2 + ar)
kfade     =         xchan:k("Mix.amp", 1)          // the fade at the end
          outs      (a1) * kfade, (a2) * kfade

          sbus_clear(0)
          sbus_clear(1)
          endin

          instr     S1
ifreq     =         in_scale(1, 0)
iamp      =         ampdbfs(-18)
ipan      =         0.5
irvb      =         ampdbfs(-12)

// ; Signal Generator
kfreq     =         ifreq * (lfo(0.005, 4.7) + 1)
asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp, kfreq * 2, 10)

// ; Signal Processing

asig      =         zdf_ladder(asig, 1060 + 1000 * lfo(1, .1, 1), 1)

// ; Panning and send to mixer
al, ar    pan2      asig, ipan

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S1")
// ; stop("S1")

          instr     S2
ifreq     =         in_scale(1, 2)
iamp      =         ampdbfs(-18)
ipan      =         0.5
irvb      =         ampdbfs(-12)

// ; Signal Generator
kfreq     =         ifreq * (lfo(0.005, 4.7) + 1)
asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp, kfreq * 2, 10)

// ; Signal Processing

asig      =         zdf_ladder(asig, 1060 + 1000 * lfo(1, .117, 1), 1)

// ; Panning and send to mixer
al, ar    pan2      asig, ipan

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S2")

          instr     S3
ifreq     =         from_root(1, 4)
iamp      =         ampdbfs(-18)
ipan      =         0.75
irvb      =         ampdbfs(-12)

// ; Signal Generator
kfreq     =         ifreq * (lfo(0.005, 4.7) + 1)
asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp, kfreq * 2, 10)

// ; Signal Processing

asig      =         zdf_ladder(asig, 1060 + 1000 * lfo(1, .097, 1), 10)

// ; Panning and send to mixer
al, ar    pan2      asig, ipan

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

          start("S3")

          instr     Synth1
ifreq     =         p4
iamp      =         p5
ipan      =         0.3
irvb      =         ampdbfs(-18)

// ; Signal Generator
asig      =         vco2(iamp, ifreq)
asig      +=        vco2(iamp * 0.5, ifreq * 2.00134, 10)

asig      =         zdf_ladder(asig, expon(2000, p3, 60), 4)

// ; Signal Processing

// ; Panning and send to mixer
al, ar    pan2      asig, ipan

          sbus_mix(0, al, ar)
          sbus_mix(1, al * irvb, ar * irvb)
          endin

// ; schedule("Synth1", 0, 0.25, in_scale(-2, rand(array(0,1,2,4,5,6))), ampdbfs(-12))
</CsInstruments>
<CsScore>
i "Mixer"      0  36
i "Clock"      0  36
i "FadeOutMix" 30 6
e 36
</CsScore>
</CsoundSynthesizer>
