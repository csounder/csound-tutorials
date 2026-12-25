<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-dance-modern.csd: Dance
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

// ; Iterative Euclidean Beat Generator
// ; Returns string of 1 and 0's
          opcode    euclid_str, S, ii
ihits, isteps xin

Sleft     =         "1"
Sright    =         "0"

ileft     =         ihits
iright    =         isteps - ileft

          while iright > 1 do
          if (iright > ileft) then
iright    =         iright - ileft
Sleft     =         strcat(Sleft, Sright)
          else
itemp     =         iright
iright    =         ileft - iright
ileft     =         itemp
Stemp     =         Sleft
Sleft     =         strcat(Sleft, Sright)
Sright    =         Stemp
          endif
          od

Sout      =         ""
indx      =         0
          while (indx < ileft) do
Sout      =         strcat(Sout, Sleft)
indx      +=        1
          od
indx      =         0
          while (indx < iright) do
Sout      =         strcat(Sout, Sright)
indx      +=        1
          od

          xout      Sout
          endop

          opcode    euclid, i, iio
ihits, isteps, itick xin

          if(itick <= 0) then
itick     =         now_tick()
          endif

Sval      =         euclid_str(ihits, isteps)
indx      =         itick % strlen(Sval)
          xout      strtol(strsub(Sval, indx, indx + 1))
          endop

          opcode    euclidplay, 0, iiiSiip
ihits, isteps, itick, Sinstr, idur, ifreq, iamp xin

          if(euclid(ihits, isteps, itick) == 1) then
          schedule(Sinstr, 0, idur, ifreq, iamp)
          endif
          endop

          opcode    euclidplay, 0, iiSiip
ihits, isteps, Sinstr, idur, ifreq, iamp xin

itick     =         i(gk_clock_tick)

          if(euclid(ihits, isteps, itick) == 1) then
          schedule(Sinstr, 0, idur, ifreq, iamp)
          endif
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

// SuperSaw sound using 9 bandlimited saws (3 sets of detuned saws at octaves)
          instr     SSaw
asig      =         vco2(1, p4)
asig      +=        vco2(1, p4 * cent(9.04234))
asig      +=        vco2(1, p4 * cent(-7.214342))

asig      +=        vco2(1, p4 * cent(1206.294143))
asig      +=        vco2(1, p4 * cent(1193.732))
asig      +=        vco2(1, p4 * cent(1200))

asig      +=        vco2(1, p4 * cent(2406.294143))
asig      +=        vco2(1, p4 * cent(2393.732))
asig      +=        vco2(1, p4 * cent(2400))

asig      *=        0.1
icut      =         xchan:i("SSaw.cut", 16000)
asig      =         zdf_ladder(asig, expseg(icut, p3 - 0.05, icut, 0.05, 200), 0.5)
asig      *=        p5
asig      =         declick(asig)

          pan_verb_mix(asig, xchan:i("SSaw.pan", 0.5), xchan:i("SSaw.rvb", chnget:i("rvb.default")))
          endin

// Organ sound based on M1 Organ 2 patch
          instr     Organ2
asig      =         vco2(1, p4, 4, 0.25)
asig      +=        vco2(0.8, p4 * 2, 12)
asig      +=        vco2(0.3, p4 * 3, 10)

icutStart =         limit:i(xchan:i("Organ2.cut", 2000), 40, sr * 1/2)
icutEnd   =         limit:i(xchan:i("Organ2.cutEnd", 500), 40, sr * 1/2)
asig      =         zdf_ladder(asig, expseg(icutStart, 0.08, icutEnd, p3, icutEnd), 2)

asig      *=        p5 * 0.67
asig      =         declick(asig)

          pan_verb_mix(asig, xchan:i("Organ2.pan", 0.5), xchan:i("Organ2.rvb", chnget:i("rvb.default")))
          endin

          instr     ms20_bass
ipch      =         p4
iamp      =         p5
aenv      =         expseg(1000, 0.1, ipch * 2, p3 - .05, ipch * 2)

asig      =         vco2(1.0, ipch)
asig      =         K35_hpf(asig, ipch, 5, 0, 1)
asig      =         K35_lpf(asig, aenv, 8, 0, 1)

asig      *=        expon:a(iamp, p3, 0.0001)

          pan_verb_mix(asig, xchan:i("ms20_bass.pan", 0.5), xchan:i("ms20_bass.rvb", chnget:i("rvb.default")))
          endin

// FM 3:1 C:M ratio, 2->0.025 index, nice for bass
          instr     FM1
icar      =         xchan("FM1.car", 1)
imod      =         xchan("FM1.mod", 3)
asig      =         foscili(p5, p4, icar, imod, expon(2, 0.2, 0.025))
asig      =         declick(asig) * 0.5
          pan_verb_mix(asig, xchan:i("FM1.pan", 0.5), xchan:i("FM1.rvb", chnget:i("rvb.default")))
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

// Author: Steven Yi
// Description: Dance
// Date: 2019-06-27

          chnset(0.7, "Sub6.rvb")
          chnset(0.7, "Sub7.rvb")
          chnset(0.5, "ms20_bass.rvb")

          instr     P1

          hexplay("9280000000000000", "Sub6", p3, in_scale(0, xoscm(1, array(-1,-1,0,0))), fade_in(16, 128) * ampdbfs(-12))

          hexplay("0092800000000000", "Sub7", p3, in_scale(1, xoscm(1, array(0,0,-1,-1))), fade_in(17, 128) * ampdbfs(-12))

          hexplay("f", "FM1", p3, in_scale(-2, xoscb(1.7, array(0,7,2,4))), fade_in(13, 128) * ampdbfs(-12))

          hexplay("f", "Organ2", p3, in_scale(1, xoscb(1, array(0,4,7,4))), fade_in(15, 128) * ampdbfs(-12))

          hexplay("f000", "Sub1", p3, in_scale(2, 0), fade_in(21, 128) * ampdbfs(-12))

          hexplay("92", "ms20_bass", p3 * 3, in_scale(1, xlin(phsm(2), 14, 0)), fade_in(7, 128) * ampdbfs(-12))

          hexplay("8", "BD", p3, in_scale(-1, 0), fade_in(5, 128) * ampdbfs(-6))

          euclidplay(13, 32, "Claves", p3, in_scale(-1, 0), fade_in(20, 128) * ampdbfs(-12))

          hexplay("0000a800a800a800", "SSaw", p3, in_scale(0, 0), fade_in(23, 128) * ampdbfs(-12))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
