<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-ambient-modern.csd: Ambient
// Steven Yi. From The Csound Catalog: Steven Yi: Live Coding. Modern (Csound 7) style.

sr = 44100
ksmps = 32
nchnls = 2
0dbfs = 1

// ; FROM THE LIVE CODE LIBRARY (csound-live-code, Steven Yi): only what this piece uses

gk_tempo  init      120

// Set tempo of global clock to itempo value in beats per minute.
          opcode    set_tempo, 0, i
itempo    xin
gk_tempo  init      itempo
          endop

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

// Returns random item from karray.
          opcode    rand, i, k[]
kvals[]   xin
indx      =         int(random(0, lenarray(kvals)))
ival      =         i(kvals, indx)
          xout      ival
          endop

// Returns random item from String array.
          opcode    rand, S, S[]
Svals[]   xin
indx      =         int(random(0, lenarray(Svals)))
Sval      =         Svals[indx]
          xout      Sval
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

giorgan_claribel_flute =         ftgen(0, 0, 65536, 10, 1, ampdbfs(-30), ampdbfs(-35), ampdbfs(-40), ampdbfs(-32), ampdbfs(-40), ampdbfs(-42))

          instr     Organ3
asig      =         oscili(p5, p4, giorgan_claribel_flute)
asig      +=        oscili(p5, p4 * 2, giorgan_claribel_flute)
// asig += oscili(p5, p4 * 0.5)

asig      *=        linen:a(1, .02, p3, .01)

          pan_verb_mix(asig, xchan:i("Organ3.pan", 0.5), xchan:i("Organ3.rvb", chnget:i("rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

// ; Author: Steven Yi
// ; Description: Ambient
// ; Date: 2020.03.01

          instr     S1
p3        *=        1.5
asig      =         vco2(1, p4)
asig      +=        vco2(0.5, p4 * 2.001342340234)
asig      +=        vco2(0.25, p4 * 1.50234234234)

asig      =         zdf_ladder(asig, cpsoct(linseg(10, 4, 5, 1, 5)), 6)

asig      *=        0.6
asig      *=        linen:a(p5, 0.01, p3, .01)
          pan_verb_mix(asig, 0.4, 0.5)
          endin

          instr     S2
asig      =         vco2(1, p4, 10)
asig      +=        vco2(1, p4 * 0.99934234234, 10)
asig      +=        vco2(0.5, p4 * 2.001342340234)

asig      =         zdf_ladder(asig, cpsoct(linseg(10, 4, 5, 1, 4)), 6)

asig      *=        0.4
asig      *=        linen:a(p5, 0.01, p3, .01)
          pan_verb_mix(asig, 0.5, 0.7)
          endin

          instr     S3
klfo      =         semitone(oscili:k(.2, 1.734))
asig      =         vco2(1, p4 * klfo)
asig      +=        vco2(0.25, klfo * p4 * 2.001342340234)
asig      +=        vco2(0.5, klfo * p4 * 1.50234234234)

asig      =         zdf_ladder(asig, cpsoct(linseg(7, p3/2, 11, p3/2, 7)), 6)

asig      *=        0.4
asig      *=        linen:a(p5, 0.01, p3, .01)
          pan_verb_mix(asig, random:i(0.2, 0.8), 0.3)
          endin

          schedule("S3", 0, 10, in_scale(rand(array(0, 1)), rand(array(0,2,4,6,8))), 0.5)

          instr     R1
kvals[]   =         fillarray(0, 2, 4, -1)
ival      =         cycle(p4, kvals)

          if(ival >= 0) then
          schedule("S1", 0, p3, in_scale(0, ival), ampdbfs(-12))
          else
p3        +=        random:i(-0.1, 0.1)
          endif

          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 + 1)
          endif
          endin

          schedule("R1", 0, 5.7)

          instr     R2
kvals[]   =         fillarray(5, 4, -1, 2)
ival      =         cycle(p4, kvals)

          if(ival >= 0) then
          schedule("S2", 0, p3, in_scale(0, ival), ampdbfs(-12))
          else
p3        +=        random:i(-0.1, 0.1)

          endif

          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 + 1)
          endif
          endin

          schedule("R2", 0, 5.7)

          instr     R3
kvals[]   =         fillarray(3, 1, 2, 2, -1, -1)
ival      =         cycle(p4, kvals)

          if(ival >= 0) then
          schedule("S2", 0, p3, in_scale(-1, ival), ampdbfs(-12))
          else
p3        +=        random:i(-0.1, 0.1)
          endif

          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 + 1)
          endif
          endin

          schedule("R3", 0, 4.77)

          instr     R4
kvals[]   =         fillarray(6, 7, 8, 9, 8, 7, 8, 7)
ival      =         cycle(p4, kvals)

          if(ival >= 0) then
          schedule("S2", 0, p3, in_scale(0, ival), ampdbfs(-12))
          else
p3        +=        random:i(-0.1, 0.1)
          endif

          if (times:i() < 32) then
          schedule(p1, p3, p3, p4 + 1)
          endif
          endin

          schedule("R4", 0, 5.1034)

          set_tempo(128)

          instr     P1
iv        =         ((p4 << 1) | (p4 << 2)) % 64 % 29 % 5
          hexplay("f", "Organ3", p3, in_scale(1, iv), fade_in(5, 128) * ampdbfs(-30))

iv        =         ((p4 << 2) | (p4 << 3)) % 64 % 23 % 5
          hexplay("f", "Organ3", p3, in_scale(0, iv), fade_in(6, 128) * ampdbfs(-27))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
