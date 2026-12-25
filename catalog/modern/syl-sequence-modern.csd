<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-sequence-modern.csd: Sequence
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

          instr     Clock                              // our clock
// ; tick at 1/16th note
kspeed    init      1                                  // Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60       // frequency of 16th note
kdur      =         1 / kfreq                          // duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr      // step size in quarter notes per buffer
kstep16th =         kfreq / kr                         // step size in 16th notes per buffer
gk_now    +=        kstep                              // advance beat clock
gk_clock_internal +=        kstep16th                  // advance 16th note clock

// checks if next buffer will be one where clock will
// trigger.  If so, then schedule event for time 0
// which will get processed next buffer.
          if(gk_clock_internal + kstep16th >= 1.0 ) then
gk_clock_internal -=        1.0
gk_clock_tick +=        1
          event("i", "Perform", 0, kdur, gk_clock_tick)
          endif
          endin

          opcode    choose, i, i
iamount   xin
ival      =         0

          if(random(0,1) < limit:i(iamount, 0, 1)) then
ival      =         1
          endif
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

// Modified clap instrument by Istvan Varga (clap1.orc)
          instr     Clap
ifreq     =         p4                                 // ignore
iamp      =         p5

ibpfrq    =         1046.5                             // bandpass filter frequency
kbpbwd    =         port:k(ibpfrq*0.25, 0.03, ibpfrq*4.0) // bandpass filter bandwidth
idec      =         0.5                                // decay time

a1        =         1.0
a1_       delay1    a1
a1        =         a1 - a1_
a2        delay     a1, 0.011
a3        delay     a1, 0.023
a4        delay     a1, 0.031

a1        tone      a1, 60.0
a2        tone      a2, 60.0
a3        tone      a3, 60.0
a4        tone      a4, 1.0 / idec

aenv1     =         a1 + a2 + a3 + a4*60.0*idec

a_        unirand   2.0
a_        =         aenv1 * (a_ - 1.0)
a_        butterbp  a_, ibpfrq, kbpbwd

aout      =         a_ * 80 * iamp                     // 
          pan_verb_mix(aout, xchan:k("Clap.pan", 0.7), xchan:k("Clap.rvb", chnget:i("drums.rvb.default")))
          endin

gi_808_sine ftgen     0, 0, 1024, 10, 1                // A SINE WAVE

gi_808_cos ftgen     0, 0, 65536, 9, 1, 1, 90          // A COSINE WAVE

// Bass Drum - From Iain McCurdy's TR-808.csd
          instr     BD                                 // BASS DRUM
p3        =         2 * xchan("BD.decay", 0.5)         // NOTE DURATION. SCALED USING GUI 'Decay' KNOB

ilevel    =         xchan("BD.level", 1) * 2
itune     =         xchan("BD.tune", 0)

// SUSTAIN AND BODY OF THE SOUND
kmul      =         transeg(0.2, p3*0.5, -15, 0.01, p3*0.5, 0, 0) // PARTIAL STRENGTHS MULTIPLIER USED BY GBUZZ. DECAYS FROM A SOUND WITH OVERTONES TO A SINE TONE.
kbend     =         transeg(0.5, 1.2, -4, 0, 1, 0, 0)  // SLIGHT PITCH BEND AT THE START OF THE NOTE
asig      =         gbuzz(0.5, 50*octave(itune)*semitone(kbend), 20, 1, kmul, gi_808_cos) // GBUZZ TONE
aenv      =         transeg:a(1, p3-0.004, -6, 0)      // AMPLITUDE ENVELOPE FOR SUSTAIN OF THE SOUND
aatt      =         linseg:a(0, 0.004, 1, .01, 1)      // SOFT ATTACK
asig      =         asig*aenv*aatt

// HARD, SHORT ATTACK OF THE SOUND
aenv      =         linseg:a(1, 0.07, 0, .01, 0)       // AMPLITUDE ENVELOPE (FAST DECAY)
acps      =         expsega(400, 0.07, 0.001, 1, 0.001) // FREQUENCY OF THE ATTACK SOUND. QUICKLY GLISSES FROM 400 Hz TO SUB-AUDIO
aimp      =         oscili(aenv, acps*octave(itune*0.25), gi_808_sine) // CREATE ATTACK SOUND

amix      =         ((asig*0.5)+(aimp*0.35))*ilevel*p5 // MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

          pan_verb_mix(amix, xchan:k("BD.pan", 0.5), xchan:k("BD.rvb", chnget:i("drums.rvb.default")))
          endin

// Open High Hat - From Iain McCurdy's TR-808.csd
          instr     OHH                                // OPEN HIGH HAT

idur      =         xchan("OHH.decay", 1.0)
ilevel    =         xchan("OHH.level", 1)
itune     =         xchan("OHH.tune", 0)
ioct      =         octave:i(itune)

kFrq1     =         296*ioct                           // FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*ioct
kFrq3     =         365*ioct
kFrq4     =         348*ioct
kFrq5     =         420*ioct
kFrq6     =         835*ioct
p3        =         0.5*idur                           // DURATION OF THE NOTE

// SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
// PITCHED ELEMENT
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0           // AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                               // PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                 // PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6             // MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*ioct, 5000, 1           // BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                         // HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                         // ...AND AGAIN
amix      =         amix*aenv                          // APPLY THE AMPLITUDE ENVELOPE

// NOISE ELEMENT
anoise    noise     0.8, 0                             // GENERATE SOME WHITE NOISE
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0           // CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, p3-0.1, 9000     // CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                        // LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                       // HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                        // APPLY THE AMPLITUDE ENVELOPE

// MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*ilevel*p5*0.55

          pan_verb_mix(amix, xchan:k("OHH.pan", 0.5), xchan:k("OHH.rvb", chnget:i("drums.rvb.default")))
          endin

// Closed High Hat - From Iain McCurdy's TR-808.csd
          instr     CHH                                // CLOSED HIGH HAT
idur      =         xchan("CHH.decay", 1.0)
ilevel    =         xchan("CHH.level", 1)
itune     =         xchan("CHH.tune", 0)
ioct      =         octave:i(itune)

kFrq1     =         296*ioct                           // FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*ioct
kFrq3     =         365*ioct
kFrq4     =         348*ioct
kFrq5     =         420*ioct
kFrq6     =         835*ioct
idur      =         0.088*idur                         // DURATION OF THE NOTE
p3        =         limit:i(idur, 0.1, 10)             // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)

iohh      =         nstrnum("OHH")
iactive   =         active(iohh)                       // SENSE ACTIVITY OF PREVIOUS INSTRUMENT (OPEN HIGH HAT)
          if iactive>0 then                            // IF 'OPEN HIGH HAT' IS ACTIVE...
          turnoff2  iohh, 0, 0                         // TURN IT OFF (CLOSED HIGH HAT TAKES PRESIDENCE)
          endif

// PITCHED ELEMENT
aenv      expsega   1, idur, 0.001, 1, 0.001           // AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                               // PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                 // PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6             // MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*ioct, 5000, 1           // BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                         // HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                         // ...AND AGAIN
amix      =         amix*aenv                          // APPLY THE AMPLITUDE ENVELOPE

// NOISE ELEMENT
anoise    noise     0.8, 0                             // GENERATE SOME WHITE NOISE
aenv      expsega   1, idur, 0.001, 1, 0.001           // CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, idur-0.1, 9000   // CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                        // LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                       // HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                        // APPLY THE AMPLITUDE ENVELOPE

// MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*ilevel*p5*0.55

          pan_verb_mix(amix, xchan:k("CHH.pan", 0.5), xchan:k("CHH.rvb", chnget:i("drums.rvb.default")))
          endin

gi_reverb_mixer_on init      1
          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

// ; Author: Steven Yi
// ; Title: Sequence
// ; 2019-03-12

          instr     Mixer
a1, a2    sbus_read 0
a3, a4    sbus_read 1

arl, arr  reverbsc  a3, a4, 0.8, 12000

a1        =         tanh(a1 + arl)
a2        =         tanh(a2 + arr)
kfade     =         xchan:k("Mix.amp", 1)              // the fade at the end
          outs      (a1) * kfade, (a2) * kfade
          sbus_clear(0)
          sbus_clear(1)

          endin

          instr     S1
iamp      =         ampdbfs(-12)
ipch      =         in_scale(-2, 0)
asig      =         vco2(iamp, ipch)
asig      +=        vco2(iamp, ipch * 1.0037)
asig      +=        vco2(iamp * 0.25, ipch * 2.0037, 10)

klfo      =         lfo(0.4, 4) + 0.5

asig      *=        vco2(0.5, 0.2, 10) + 0.5
asig      *=        vco2(0.5, 4.17, 10) + 0.5
asig      *=        vco2(0.5, 9.17, 10) + 0.5

asig      =         zdf_ladder(asig, 8000 * klfo, 7 * klfo)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S1")

          instr     S2
iamp      =         ampdbfs(-12)
ipch      =         in_scale(-2, 0)
asig      =         vco2(iamp, ipch, 10)
asig      +=        vco2(iamp, ipch * 1.0037)
asig      +=        vco2(iamp * 0.25, ipch * 2.0037, 10)

klfo      =         lfo(0.4, 4) + 0.5

asig      *=        vco2(0.5, 0.13, 10) + 0.5
asig      *=        vco2(0.5, 3.17, 10) + 0.5
asig      *=        vco2(0.5, 7.17, 10) + 0.5

asig      =         zdf_ladder(asig, 8000 * klfo, 7 * klfo)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S2")

          instr     S3
iamp      =         ampdbfs(-18)
ipch      =         in_scale(1, 0)
asig      =         vco2(iamp, ipch)
asig      +=        vco2(iamp, ipch * 1.0037)
asig      +=        vco2(iamp * 0.25, ipch * 2.0037, 10)

ifreq     =         0.1
asig      *=        vco2(0.5, ifreq, 10) + 0.5
asig      *=        phasor(ifreq * 2)

asig      =         zdf_ladder(asig, 12000, 3)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S3")

          instr     S4
iamp      =         ampdbfs(-18)
ipch      =         in_scale(0, 0)
asig      =         vco2(iamp, ipch)
asig      +=        vco2(iamp, ipch * 1.0037)
asig      +=        vco2(iamp * 0.25, ipch * 2.0037, 10)

ifreq     =         0.063
asig      *=        vco2(0.5, ifreq, 10) + 0.5
asig      *=        phasor(ifreq * 2)

asig      =         zdf_ladder(asig, 12000, 3)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S4")

          instr     S5
iamp      =         ampdbfs(-18)
kpch      =         in_scale(0, oscil(3.7, array(4, 2, 3)))
asig      =         vco2(iamp, kpch)
asig      +=        vco2(iamp, kpch * 1.0037)
asig      +=        vco2(iamp * 0.25, kpch * 2.0037, 10)
asig      +=        vco2(iamp * 0.55, kpch * 4.0037)

ifreq     =         0.12
asig      *=        vco2(0.5, ifreq, 10) + 0.5

asig      =         zdf_ladder(asig, 12000, 3)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S5")

          instr     S6
iamp      =         ampdbfs(-18)
kpch      =         in_scale(2, oscil(8.13, array(0, 7, 4)))
asig      =         vco2(iamp, kpch)
asig      +=        vco2(iamp, kpch * 1.0037)
asig      +=        vco2(iamp * 0.25, kpch * 2.0037, 10)
asig      +=        vco2(iamp * 0.55, kpch * 4.0037)

ifreq     =         0.8
asig      *=        vco2(0.5, ifreq, 2, 0.25) + 0.5

asig      =         zdf_ladder(asig, 12000, 3)

arl       =         asig * ampdbfs(-12)
          sbus_mix(0, asig, asig)
          sbus_mix(1, arl, arl)

          endin

          start("S6")

          instr     P1
          hexplay("120234029834", "CHH", p3, in_scale(-1, 0), fade_in(6, 128) * ampdbfs(-12) * choose(0.7))

          hexplay("000800808000800008", "Clap", p3, in_scale(-1, 0), fade_in(8, 128) * ampdbfs(-6))

          hexplay("8080800", "BD", p3, in_scale(-1, 0), fade_in(7, 128) * ampdbfs(-9))
          endin
</CsInstruments>
<CsScore>
i "Mixer"      0  36
i "Clock"      0  36
i "FadeOutMix" 30 6
e 36
</CsScore>
</CsoundSynthesizer>
