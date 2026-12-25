<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-synth-groove-2-modern.csd: Synth Groove 2
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; FROM THE LIVE CODE LIBRARY (csound-live-code, Steven Yi): only what this piece uses

gk_tempo  init      120

          instr     Perform
ibeat     =         p4

          schedule("P1", 0, p3, ibeat)
          endin

gk_clock_internal init      1

gk_clock_tick init      -1

gk_now    init      0

// Returns current clock tick at init time
          opcode    now_tick, i, 0
          xout      i(gk_clock_tick)
          endop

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
          event("i", "Perform", 0, kdur, gk_clock_tick)
          endif
          endin

// Cycles through karray using index.
          opcode    cycle, i, ik[]
indx, kvals[] xin
ival      =         i(kvals, indx % lenarray(kvals))
          xout      ival
          endop

          opcode    hexbeat, i, So
Spat, itick xin

          if(itick <= 0) then
itick     =         now_tick()
          endif

istrlen   =         strlen(Spat)

iout      =         0

          if (istrlen > 0) then
// ; 4 bits/beats per hex value
ipatlen   =         strlen(Spat) * 4
// ; get beat within pattern length
itick     =         itick % ipatlen
// ; figure which hex value to use from string
ipatidx   =         int(itick / 4)
// ; figure out which bit from hex to use
ibitidx   =         itick % 4

// ; convert individual hex from string to decimal/binary
ibeatPat  =         strtol(strcat("0x", strsub(Spat, ipatidx, ipatidx + 1)))

// ; bit shift/mask to check onset from hex's bits
iout      =         (ibeatPat >> (3 - ibitidx)) & 1
          endif

          xout      iout

          endop

          opcode    hexplay, 0, SiSiip
Spat, itick, Sinstr, idur, ifreq, iamp xin

          if(iamp > 0 && strlen(Sinstr) > 0 && hexbeat(Spat, itick) == 1) then
          schedule(Sinstr, 0, idur, ifreq, iamp )
          endif
          endop

          opcode    hexplay, 0, SSiip
Spat, Sinstr, idur, ifreq, iamp xin

itick     =         i(gk_clock_tick)

          if(iamp > 0 && strlen(Sinstr) > 0 && hexbeat(Spat, itick) == 1) then
          schedule(Sinstr, 0, idur, ifreq, iamp )
          endif
          endop

          opcode    phsb, i, i
ibeats    xin
iticks    =         ibeats * 4
          xout      i(gk_clock_tick) % iticks / iticks
          endop

          opcode    phsm, i, i
imeasures xin
iticks    =         imeasures * 4 * 4
          xout      i(gk_clock_tick) % iticks / iticks
          endop

// Non-interpolating oscillator. Given phase in range 0-1, returns value within the give k-array table.
          opcode    xosc, i, ik[]
iphase, kvals[] xin
indx      =         int(lenarray:i(kvals) * (iphase % 1))
          xout      i(kvals, indx)
          endop

// Non-interpolating oscillator. Given phase duration in beats, returns value within the give k-array table. (shorthand for xosc(phsb(ibeats), karr) )
          opcode    xoscb, i, ik[]
ibeats, kvals[] xin
          xout      xosc(phsb(ibeats), kvals)
          endop

// Non-interpolating oscillator. Given phase duration in measures, returns value within the give k-array table. (shorthand for xosc(phsm(ibeats), karr) )
          opcode    xoscm, i, ik[]
ibeats, kvals[] xin
          xout      xosc(phsm(ibeats), kvals)
          endop

          opcode    xosci, i, ik[]
iphase, kvals[] xin
ilen      =         lenarray:i(kvals)
indx      =         ilen * (iphase % 1)
ibase     =         int(indx)
ifrac     =         indx - ibase

iv0       =         i(kvals, ibase)
iv1       =         i(kvals, (ibase + 1) % ilen)
          xout      iv0 + (iv1 - iv0) * ifrac
          endop

          opcode    xoscim, i, ik[]
ibeats, kvals[] xin
          xout      xosci(phsm(ibeats), kvals)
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

          opcode    oscil, k, kk[]
kfreq, kin[] xin
ilen      =         lenarray(kin)
kphs      =         phasor:k(kfreq)
kout      =         kin[int(kphs * ilen) % ilen]
          xout      kout
          endop

gi_fade_range init      -30

// Given a fade channel identifier (number) and number of ticks to fade over time, advances from current fade channel value towards 0dbfs (1.0) using the globally set fade range. (By default starts fading in from -30dBfs and stops at 0dbfs.)
          opcode    fade_in, i, ii
ident, inumticks xin
Schan     =         sprintf("fade_chan_%d", ident)
ival      =         chnget:i(Schan)
          if(ival < 1.0) then
ival      =         limit:i(ival + (1 / inumticks), 0, 1.0)
          chnset(ival, Schan)
iret      =         ampdbfs((1- ival) * gi_fade_range)
          else
iret      =         ival
          endif

          xout      iret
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

gi_reverb_mixer_on init      0

          instr     ReverbMixer
kwet      init      1                              // Reverb, 0 to 2

gi_reverb_mixer_on init      1

// ; dry and reverb send signals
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
// ; Panning and send to mixer
al, ar    pan2      asig, kpan

          if(gi_reverb_mixer_on == 1) then
          sbus_mix(0, al, ar)
          sbus_mix(1, al * krvb, ar * krvb)
          else
          outs      al, ar
          endif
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

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

          xchnset("Reverb.fb", 0.85)

          instr     S1

asig      =         vco2(p5, p4)
asig      +=        vco2(p5, p4 * 2 * random:i(1, 1.01), 4, .42)
asig      +=        vco2(p5, p4 * random:i(1, 1.01), 12)

kcut      =         xoscim(8, array(8, 11)) + port(oscil:k(8, array(0, 1, 2, 1)), 0.05)
kcut      +=        linseg:k(0, .02, 1, .05, 0, p3, 0) * 2

asig      =         zdf_2pole(asig, cpsoct(kcut), xoscim(8, array(.5, 2)))

asig      *=        linen:a(.25, 0.01, p3, .01)

          pan_verb_mix(asig, 0.5, 0.4)

          endin

          instr     S2

asig      =         vco2(p5, p4)
asig      +=        vco2(p5, p4 * 2, 10)

kcut      =         10 + oscil:k(8, array(0, 1, 2, 1))
kcut      +=        linseg:k(0, .02, 1, .05, 0, p3, 0) * 2

asig      =         zdf_2pole(asig, cpsoct(kcut), .5)

asig      *=        linen:a(.25, 0.1, p3, .01)

          pan_verb_mix(asig, 0.5, 0.2)

          endin

          instr     S3

asig      =         vco2(p5, p4, 10)
asig      +=        vco2(p5, p4 * 2)

kcut      =         10 + port(oscil:k(8, array(0, 1, 2, 1)), 0.05)
kcut      +=        linseg:k(0, .02, 1, .05, 0, p3, 0) * 2

asig      =         zdf_2pole(asig, cpsoct(kcut), .5)

asig      *=        linen:a(.5, 0.01, p3, .01)

          pan_verb_mix(asig, 0.5, 0.1)

          endin

          instr     P1

iv        =         xoscm(4, array(0, 0, 4, 5))

          hexplay("f000", "S1", p3, in_scale(-1, xoscb(1, array(0,4,7,11))), fade_in(5, 128) * ampdbfs(-12))

          hexplay("a", "S1", p3, in_scale(0, xoscb(2, array(0,2,4,5))), fade_in(6, 128) * ampdbfs(-12))

          hexplay("6a", "S1", p3, in_scale(2, 0), fade_in(7, 128) * ampdbfs(xoscim(16, array(-20, -12))))

          hexplay("f", "S1", p3, in_scale(1, xoscb(1, array(0,2,4,7))), fade_in(8, 128) * ampdbfs(-12))

          hexplay("a", "S2", p3, in_scale(2, cycle(p4, array(0,4,2,7))), fade_in(12, 128) * ampdbfs(-12))

          hexplay("f", "S2", p3, in_scale(2, 4), fade_in(13, 128) * ampdbfs(xoscim(16, array(-24, -16))))

          hexplay("9000", "S3", p3, in_scale(-2, 0), fade_in(14, 128) * ampdbfs(-13))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
