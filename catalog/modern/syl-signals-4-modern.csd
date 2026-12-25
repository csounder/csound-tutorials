<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-signals-4-modern.csd: Signals 4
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
// ; Title: Signals 4
// ; 2019-04-19

          instr     Mixer
// ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.65), xchan:k("Reverb.cut", 12000)

kamp      =         xchan:k("Mix.master", 1.0)

a1        =         tanh(a1 + al) * kamp
a2        =         tanh(a2 + ar) * kamp
kfade     =         xchan:k("Mix.amp", 1)          // the fade at the end
          outs      (a1) * kfade, (a2) * kfade

          sbus_clear(0)
          sbus_clear(1)
          endin

          instr     M1
          chnset(lfo(0.5, 2, 2) + 0.5, "Mix.master")
          endin

// start("M1")
// kill("M1")

          opcode    send_mix, 0, akk
asig, kpan, krvb xin
// ; Panning and send to mixer
al, ar    pan2      asig, kpan

          sbus_mix(0, al, ar)
          sbus_mix(1, al * krvb, ar * krvb)
          endop

          instr     S1
ifreq     =         80
iamp      =         ampdbfs(-9)
ipan      =         0.5
irvb      =         ampdbfs(-12)

// ; Signal Generator
asig      =         vco2(iamp, ifreq)
asig      +=        vco2(iamp, ifreq * 1.002349829340289)

asig      +=        vco2(iamp, ifreq * 1.5, 10)
asig      +=        vco2(iamp * 0.5, ifreq * 4, 2, 0.8)

ilfo      =         0.1

asig      *=        vco2(0.2, ilfo * 20, 2, 0.25) + 0.35

asig      =         zdf_ladder(asig, lfo(5000, ilfo, 1) + 6500, 5)

asig      *=        linsegr(0, 0.02, 1, 0.02, 0) * iamp

          send_mix(asig, ipan, irvb)
          endin

          start("S1")
// ;stop("S1")

          instr     S2
ifreq     =         120
iamp      =         ampdbfs(-9)
ipan      =         0.78
irvb      =         ampdbfs(-12)

// ; Signal Generator
asig      =         vco2(iamp, ifreq)
asig      +=        vco2(iamp, ifreq * 1.002349829340289)

asig      +=        vco2(iamp, ifreq * 1.5, 10)

ilfo      =         0.05

asig      *=        vco2(0.5, ilfo, 2, 0.25) + 0.5
asig      *=        vco2(0.5, ilfo * 40, 2, 0.25) + 0.5

asig      =         zdf_ladder(asig, lfo(5000, ilfo, 1) + 7500, 5)

asig      *=        linsegr(0, 0.02, 1, 0.02, 0) * iamp

          send_mix(asig, ipan, irvb)
          endin

          start("S2")

          instr     S3
ifreq     =         480
iamp      =         ampdbfs(-12)
ipan      =         0.22
irvb      =         ampdbfs(-12)

// ; Signal Generator
asig      =         vco2(iamp, ifreq)
asig      +=        vco2(iamp, ifreq * 1.002349829340289)

asig      +=        vco2(iamp, ifreq * 1.5, 10)

ilfo      =         0.25

asig      *=        vco2(0.5, ilfo, 2, 0.125) + 0.5
asig      *=        vco2(0.5, ilfo * 10, 2, 0.25) + 0.5

asig      =         zdf_ladder(asig, lfo(5000, ilfo, 1) + 7500, 5)

asig      *=        linsegr(0, 0.02, 1, 0.02, 0) * iamp

          send_mix(asig, ipan, irvb)
          endin

          start("S3")

          instr     S4
ilfo      =         0.25

kfreq     =         cpsmidinn(oscil(ilfo * 15, array(70, 77, 82, 77)))
iamp      =         ampdbfs(-12)
ipan      =         0.4
irvb      =         ampdbfs(-12)

// ; Signal Generator
asig      =         vco2(iamp, kfreq)
asig      +=        vco2(iamp, kfreq * 1.002349829340289)

asig      +=        vco2(iamp, kfreq * 1.5, 10)

asig      *=        vco2(0.5, ilfo, 2, 0.125) + 0.5
asig      *=        vco2(0.5, ilfo * 10, 2, 0.25) + 0.5

asig      =         zdf_ladder(asig, lfo(5000, ilfo, 1) + 7500, 5)

asig      *=        linsegr(0, 0.02, 1, 0.02, 0) * iamp

          send_mix(asig, ipan, irvb)
          endin

          start("S4")
</CsInstruments>
<CsScore>
i "Mixer"      0  36
i "Clock"      0  36
i "FadeOutMix" 30 6
e 36
</CsScore>
</CsoundSynthesizer>
