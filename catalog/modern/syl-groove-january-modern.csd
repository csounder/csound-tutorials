<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-groove-january-modern.csd: Groove, January 2020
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

          instr     Clock                                       // our clock
// ; tick at 1/16th note
kspeed    init      1                                           // Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60                // frequency of 16th note
kdur      =         1 / kfreq                                   // duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr               // step size in quarter notes per buffer
kstep16th =         kfreq / kr                                  // step size in 16th notes per buffer
gk_now    +=        kstep                                       // advance beat clock
gk_clock_internal +=        kstep16th                           // advance 16th note clock

// checks if next buffer will be one where clock will
// trigger.  If so, then schedule event for time 0
// which will get processed next buffer.
          if(gk_clock_internal + kstep16th >= 1.0 ) then
gk_clock_internal -=        1.0
gk_clock_tick +=        1
          event("i", "Perform", 0, kdur, gk_clock_tick)
          endif
          endin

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

// Given count and period, return phase value in range [0-1)
          opcode    phs, i, ii
icount, iperiod xin
          xout      icount % iperiod / iperiod
          endop

          opcode    phs, i, i
iticks    xin
          xout      i(gk_clock_tick) % iticks / iticks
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

// Returns cosine of given phase (0-1.0)
          opcode    xcos, i, i
iphase    xin
          xout      cos(2 * 3.1415927 * iphase)
          endop

// Range version of xcos, similar to Impromptu's cosr
          opcode    xcos, i, iii
iphase, ioffset, irange xin
          xout      ioffset + (cos(2 * 3.1415927 * iphase) * irange)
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
kwet      init      1                                           // Reverb, 0 to 2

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

// Substractive Synth, 3osc
          instr     Sub1
asig      =         vco2(ampdbfs(-12), p4)
asig      +=        vco2(ampdbfs(-12), p4 * 1.01, 10)
asig      +=        vco2(ampdbfs(-12), p4 * 2, 10)
asig      =         zdf_ladder(asig, expon(10000, p3, 400), 5)
asig      =         declick(asig) * p5
          pan_verb_mix(asig, xchan:i("Sub1.pan", 0.5), xchan:i("Sub1.rvb", chnget:i("rvb.default")))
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

          instr     Bass

asig      =         vco2(p5, p4, 10)
asig      +=        vco2(p5 * 0.25, p4 * 0.9992342342, 10)
asig      +=        vco2(p5 * 0.5, p4 * 2.000234234)
aenv      =         linseg:a(1, 0.2, 0.1, p3 - 0.2, 0) * 6
asig      =         zdf_ladder(asig, cpsoct(5 + aenv), 4 )

asig      *=        linen:a(0.7, 0, p3, 0.01)

          pan_verb_mix(asig, xchan:i("Bass.pan", 0.5), xchan:i("Bass.rvb", chnget:i("rvb.default")))

          endin

// Squinewave Synth, 2 osc
          instr     Squine1
asig      squinewave a(p4), expon:a(.8, p3, .1), expon:a(.9, p3, .5), 0, 4
a2        squinewave a(p4 * 1.0019234234), expseg:a(.8, p3, .6), a(0), 0, 4

asig      =         (asig + a2 * 0.05) * p5 * 0.5
asig      =         butterhp(asig, p4)
asig      *=        linen:a(1, .015, p3, .02)
asig      =         dcblock2(asig)

          pan_verb_mix(asig, xchan:i("Squine1.pan", 0.5), xchan:i("Squine1.rvb", chnget:i("rvb.default")))

          endin

gi_lc_sine =         ftgen(0, 0, 65536, 10, 1)

// Formant Synth, buzz source, soprano ah formants
          instr     Form1
iamp      =         p5
ifreq     =         p4
asig      =         buzz(1, ifreq * (1 + lfo(.003, 4)), (sr / 2) / ifreq, gi_lc_sine)

a1        =         butterbp(asig, 800, 80)
a2        =         butterbp(asig * ampdbfs(-6), 1150, 90)
a3        =         butterbp(asig * ampdbfs(-32), 2900, 120)
a4        =         butterbp(asig * ampdbfs(-20), 3900, 130)
a5        =         butterbp(asig * ampdbfs(-50), 4950, 140)

asig      =         a1 + a2 + a3 + a4 + a5
asig      *=        35 * iamp * adsr(0.05, 0, 1, 0.01)

          pan_verb_mix(asig, xchan:i("Form1.pan", 0.5), xchan:i("Form1.rvb", chnget:i("rvb.default")))
          endin

gi_808_sine ftgen     0, 0, 1024, 10, 1                         // A SINE WAVE

gi_808_cos ftgen     0, 0, 65536, 9, 1, 1, 90                   // A COSINE WAVE

// Bass Drum - From Iain McCurdy's TR-808.csd
          instr     BD                                          // BASS DRUM
p3        =         2 * xchan("BD.decay", 0.5)                  // NOTE DURATION. SCALED USING GUI 'Decay' KNOB

ilevel    =         xchan("BD.level", 1) * 2
itune     =         xchan("BD.tune", 0)

// SUSTAIN AND BODY OF THE SOUND
kmul      =         transeg(0.2, p3*0.5, -15, 0.01, p3*0.5, 0, 0) // PARTIAL STRENGTHS MULTIPLIER USED BY GBUZZ. DECAYS FROM A SOUND WITH OVERTONES TO A SINE TONE.
kbend     =         transeg(0.5, 1.2, -4, 0, 1, 0, 0)           // SLIGHT PITCH BEND AT THE START OF THE NOTE
asig      =         gbuzz(0.5, 50*octave(itune)*semitone(kbend), 20, 1, kmul, gi_808_cos) // GBUZZ TONE
aenv      =         transeg:a(1, p3-0.004, -6, 0)               // AMPLITUDE ENVELOPE FOR SUSTAIN OF THE SOUND
aatt      =         linseg:a(0, 0.004, 1, .01, 1)               // SOFT ATTACK
asig      =         asig*aenv*aatt

// HARD, SHORT ATTACK OF THE SOUND
aenv      =         linseg:a(1, 0.07, 0, .01, 0)                // AMPLITUDE ENVELOPE (FAST DECAY)
acps      =         expsega(400, 0.07, 0.001, 1, 0.001)         // FREQUENCY OF THE ATTACK SOUND. QUICKLY GLISSES FROM 400 Hz TO SUB-AUDIO
aimp      =         oscili(aenv, acps*octave(itune*0.25), gi_808_sine) // CREATE ATTACK SOUND

amix      =         ((asig*0.5)+(aimp*0.35))*ilevel*p5          // MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

          pan_verb_mix(amix, xchan:k("BD.pan", 0.5), xchan:k("BD.rvb", chnget:i("drums.rvb.default")))
          endin

// Claves - From Iain McCurdy's TR-808.csd
          instr     Claves
idur      =         xchan("Claves.decay", 1.0)
ilevel    =         xchan("Claves.level", 1)
itune     =         xchan("Claves.tune", 0)

ifrq      =         2500*octave(itune)                          // FREQUENCY OF OSCILLATOR
idur      =         0.045   * idur                              // DURATION OF THE NOTE
p3        =         limit:i(idur, 0.1, 10)                      // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
aenv      expsega   1, idur, 0.001, 1, 0.001                    // AMPLITUDE ENVELOPE
afmod     expsega   3, 0.00005, 1, 1, 1                         // FREQUENCY MODULATION ENVELOPE. GIVES THE SOUND A LITTLE MORE ATTACK.
asig      oscili    -(aenv-0.001), ifrq*afmod, gi_808_sine, 0   // AUDIO OSCILLATOR
asig      =         asig * 0.4 * ilevel * p5                    // RESCALE AMPLITUDE

          pan_verb_mix(asig, xchan:k("Claves.pan", 0.5), xchan:k("Claves.rvb", chnget:i("drums.rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

// ; Author: Steven Yi
// ; Description: Groove
// ; Date: 2020.01.21

          instr     P1
          hexplay("aa00aa22", "Sub5", p3, in_scale(-1, (xcos(phs(p4 / 2 , 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(5, 128) * ampdbfs(-12))

          hexplay("00f80000", "Sub5", p3, in_scale(0, 2 + (xcos(phs(p4, 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(5, 128) * ampdbfs(-12))

          hexplay("000f8000", "Sub6", p3, in_scale(1, 2 + (xcos(phs(p4, 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(5, 128) * ampdbfs(-18))

          hexplay("92", "Sub1", p3, in_scale(1, 2 + (xcos(phs(p4, 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(5, 128) * ampdbfs(-18))

          hexplay("002f00", "Mode1", p3, in_scale(1, 0), fade_in(7, 128) * ampdbfs(-12))

          hexplay("00003fe0", "Bass", p3, in_scale(-1, 2 + (xcos(phs(p4, 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(6, 128) * ampdbfs(-15))

          hexplay("0f0f0fff", "Squine1", p3, in_scale(1, 2 + (xcos(phs(p4, 16), 8, 8) + xcos(phsb(2), 4, 4)) % 12), fade_in(6, 128) * ampdbfs(-18))

          hexplay("aaaaffff", "Form1", p3 * 0.7, in_scale(1, 0), fade_in(8, 128) * ampdbfs(xlin(phsm(4), -12, -30)))

          hexplay("ffffaaaa", "SynBrass", p3 * 0.7, in_scale(1, 0), fade_in(9, 128) * ampdbfs(xlin(phsm(8), -12, -30)))

          hexplay("22a2", "Claves", p3, in_scale(-1, 0), fade_in(10, 128) * ampdbfs(-12))

          hexplay("92549268", "BD", p3, in_scale(-1, 0), fade_in(11, 128) * ampdbfs(-12))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
