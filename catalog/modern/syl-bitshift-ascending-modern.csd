<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-bitshift-ascending-modern.csd: Bitshift Rhythms, Ascending Lines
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

// Returns duration of time in given number of beats (quarter notes)
          opcode    beats, i, i
inumbeats xin
ibeatdur  =         divz(60, i(gk_tempo), -1)
          xout      ibeatdur * inumbeats
          endop

// Returns duration of time in given number of measures (4 quarter notes)
          opcode    measures, i, i
inummeasures xin
          xout      beats(inummeasures * 4)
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

// Line (Ramp) oscillator. Given phase in range 0-1, return interpolated value between given istart and iend.
          opcode    xlin, i, iii
iphase, istart, iend xin
          xout      istart + (iend - istart) * iphase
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

gi_scale_major[] =         array(0, 2, 4, 5, 7, 9, 11)

gi_scale_minor[] =         array(0, 2, 3, 5, 7, 8, 10)

gi_cur_scale[] =         gi_scale_minor

gi_scale_base =         60

// Set the global scale.  Currently supports "maj" for major and "min" for minor scales.
          opcode    set_scale, 0, S
Scale     xin
          if(strcmp("maj", Scale) == 0) then
gi_cur_scale =         gi_scale_major
          else
gi_cur_scale =         gi_scale_minor
          endif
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

// Utility opcode for declicking an audio signal. Should only be used in instruments that have positive p3 duration.
          opcode    declick, a, a
ain       xin
aenv      =         linseg:a(0, 0.01, 1, p3 - 0.02, 1, 0.01, 0, 0.01, 0)
          xout      ain * aenv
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

// Saturation using tanh
          opcode    saturate, a, ak
asig, ksat xin
          xout      tanh(asig * ksat) / tanh(ksat)
          endop

// Subtractive Synth, two saws, fifth freq apart
          instr     Sub2
icut      =         xchan:i("Sub2.cut", sr / 3)
asig      =         vco2(ampdbfs(-12), p4)
asig      +=        vco2(ampdbfs(-12), p4 * 1.5)
asig      =         zdf_ladder(asig, expon(icut, p3, 400), 5)
asig      =         declick(asig) * p5
          pan_verb_mix(asig, xchan:i("Sub2.pan", 0.5), xchan:i("Sub2.rvb", chnget:i("rvb.default")))
          endin

// Subtractive Synth, detuned square/triangle
          instr     Sub5
asig      =         vco2(0.5, p4, 10)
asig      +=        vco2(0.25, p4 * 2.0001, 12)
asig      =         zdf_ladder(asig, expseg(10000, 0.1, 500, 0.1, 500), 2)
asig      =         declick(asig) * p5 * 0.75
          pan_verb_mix(asig, xchan:i("Sub5.pan", 0.5), xchan:i("Sub5.rvb", chnget:i("rvb.default")))
          endin

// Subtractive Synth, saw, K35 filters
          instr     Sub6
asig      =         vco2(p5, p4)

asig      =         K35_hpf(asig, limit:i(p4, 30, 16000), 1)
asig      =         K35_lpf(asig, expseg:k(12000, p3, limit:i(p4 * 8, 30, 12000)), 2.5)

asig      =         saturate(asig, 4.5)
asig      *=        p5 * 0.5

asig      =         declick(asig)

          pan_verb_mix(asig, xchan:i("Sub6.pan", 0.5), xchan:i("Sub6.rvb", chnget:i("rvb.default")))
          endin

// Subtractive Synth, saw + tri, K35 filters
          instr     Sub7
asig      =         vco2(p5, p4)
asig      +=        vco2(p5, p4 * 2, 4, 0.5)

asig      =         K35_hpf(asig, limit:i(p4, 30, 16000), 1)
asig      =         K35_lpf(asig, expseg:k(12000, p3, limit:i(p4 * 8, 30, 12000)), 2.5)

asig      =         saturate(asig, 4.5)
asig      *=        p5 * 0.3

asig      =         declick(asig)

          pan_verb_mix(asig, xchan:i("Sub7.pan", 0.5), xchan:i("Sub7.rvb", chnget:i("rvb.default")))
          endin

// SynthBrass subtractive synth
          instr     SynBrass
ipch      =         p4

asig      =         vco2(0.25, ipch)
asig      +=        vco2(0.25, ipch * 2.00)
asig      =         zdf_ladder(asig, expseg(12000, 0.25, 500, 0.05, 500), 4)
asig      =         declick(asig * p5)

          pan_verb_mix(asig, xchan:i("SynBrass.pan", 0.5), xchan:i("SynBrass.rvb", chnget:i("rvb.default")))
          endin

// Modal Synthesis Instrument: Percussive/organ-y sound
          instr     Mode1
asig      =         mpulse(p5, 0)

asig1     =         mode(asig, p4, p4 * 0.5)
asig1     +=        mode(asig, p4 * 2, p4 * 0.25)
asig1     +=        mode(asig, p4 * 4, p4 * 0.125)

asig      =         declick(asig1)

          pan_verb_mix(asig, xchan:i("Mode1.pan", 0.5), xchan:i("Mode1.rvb", chnget:i("rvb.default")))
          endin

// Pluck sound using impulses, noise, and waveguides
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

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

// Author: Steven Yi
// Description: Bitshift rhythms and melodic lines, ascending lines
// Date: 2019-07-07

          chnset(0.6, "Sub6.rvb")
          chnset(0.6, "Sub7.rvb")

          set_scale("maj")

          instr     P1

          hexplay("f", "Mode1", p3, in_scale(1, (p4 >> (p4 & 0x2)) & 4), fade_in(6, 128) * ampdbfs(-15))

          hexplay("f", "Mode1", p3, in_scale(1, 2 + (p4 >> (p4 & 0x2)) & 5), fade_in(7, 128) * ampdbfs(-15))

          hexplay("f", "Sub5", p3, in_scale(-1, 0 + (p4 >> (p4 & 0x5)) & 4), fade_in(10, 128) * ampdbfs(-15))

          hexplay("a", "Sub5", p3 * 2, in_scale(1, 2 + (p4 >> (p4 & 0x5)) & 4), fade_in(11, 128) * ampdbfs(-12))

          hexplay("c000", "Mode1", p3, in_scale(0, 0), fade_in(15, 128) * ampdbfs(xoscim(8, array(-22, -15))))

          if((p4 >> (p4 & 0x7)) & 2 == 2) then
ibase     =         xoscm(2, array(0, 0, 4))

          chnset(random:i(0.2, 0.8), "Plk.pan")
          schedule("Plk", 0, p3, in_scale(1, ibase), ampdbfs(-12))
          schedule("Plk", 0, p3, in_scale(1, ibase + 4), ampdbfs(-12))
          endif

          if((p4 >> (p4 & 0xb)) & 1 == 1) then
ibase     =         xlin(phsm(8), 0, 12)
          schedule("Sub2", 0, p3, in_scale(-1, ibase), ampdbfs(-12))
          schedule("Sub2", 0, p3, in_scale(-1, ibase + 4), ampdbfs(-12))
          endif

          if((p4 >> (p4 & 0x3)) & 1 == 1) then
          schedule("SynBrass", 0, p3, in_scale(2, 0), ampdbfs(-12))
          schedule("SynBrass", 0, p3, in_scale(2, 4), ampdbfs(-12))
          endif

          if((p4 >> (p4 & 0x37)) & 1 == 1) then
ibase     =         rand(array(0, 2, 4, 6))
          schedule("Sub6", 0, p3, in_scale(1, ibase), ampdbfs(-15))
          schedule("Sub6", 0, p3, in_scale(1, 2 + ibase), ampdbfs(-15))
          endif

          chnset(random:i(0.2, 0.8), "Sub7.pan")
          if((p4 >> (p4 & 0x73)) & 1 == 1) then
ibase     =         rand(array(0, 2, 4, 6))
          schedule("Sub7", 0, p3, in_scale(2, ibase), ampdbfs(-15))
          schedule("Sub7", 0, p3, in_scale(2, 2 + ibase), ampdbfs(-15))
          endif

          hexplay("8000", "VoxHumana", p3 * 15, in_scale(2, xoscm(8, array(0,1,2,3,4,5,6,7))), fade_in(13, 128) * ampdbfs(-10))

          hexplay("800", "VoxHumana", p3 * 11, in_scale(2, 2 + xoscb(24, array(0,1,2,3,4,5,6,7))), fade_in(13, 128) * ampdbfs(-10))

          hexplay("80000", "VoxHumana", p3 * 19, in_scale(2, 4 + xoscb(40, array(0,1,2,3,4,5,6,7))), fade_in(13, 128) * ampdbfs(-10))

          if(p4 % 64 == 1) then
          schedule("Sub5", 0, measures(3.7), in_scale(-2, 0), ampdbfs(-6))
          endif

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
