<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-snapshot-5-modern.csd: Live Coding Snapshot 5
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

          instr     Clock                                      // our clock
// ; tick at 1/16th note
kspeed    init      1                                          // Speed, 0.5 to 1.5
kfreq     =         (4 * gk_tempo * kspeed) / 60               // frequency of 16th note
kdur      =         1 / kfreq                                  // duration of 16th note in seconds
kstep     =         (gk_tempo * kspeed / 60) / kr              // step size in quarter notes per buffer
kstep16th =         kfreq / kr                                 // step size in 16th notes per buffer
gk_now    +=        kstep                                      // advance beat clock
gk_clock_internal +=        kstep16th                          // advance 16th note clock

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
kwet      init      1                                          // Reverb, 0 to 2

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

// FM 3:1 C:M ratio, 2->0.025 index, nice for bass
          instr     FM1
icar      =         xchan("FM1.car", 1)
imod      =         xchan("FM1.mod", 3)
asig      =         foscili(p5, p4, icar, imod, expon(2, 0.2, 0.025))
asig      =         declick(asig) * 0.5
          pan_verb_mix(asig, xchan:i("FM1.pan", 0.5), xchan:i("FM1.rvb", chnget:i("rvb.default")))
          endin

gi_808_sine ftgen     0, 0, 1024, 10, 1                        // A SINE WAVE

gi_808_cos ftgen     0, 0, 65536, 9, 1, 1, 90                  // A COSINE WAVE

// Bass Drum - From Iain McCurdy's TR-808.csd
          instr     BD                                         // BASS DRUM
p3        =         2 * xchan("BD.decay", 0.5)                 // NOTE DURATION. SCALED USING GUI 'Decay' KNOB

ilevel    =         xchan("BD.level", 1) * 2
itune     =         xchan("BD.tune", 0)

// SUSTAIN AND BODY OF THE SOUND
kmul      =         transeg(0.2, p3*0.5, -15, 0.01, p3*0.5, 0, 0) // PARTIAL STRENGTHS MULTIPLIER USED BY GBUZZ. DECAYS FROM A SOUND WITH OVERTONES TO A SINE TONE.
kbend     =         transeg(0.5, 1.2, -4, 0, 1, 0, 0)          // SLIGHT PITCH BEND AT THE START OF THE NOTE
asig      =         gbuzz(0.5, 50*octave(itune)*semitone(kbend), 20, 1, kmul, gi_808_cos) // GBUZZ TONE
aenv      =         transeg:a(1, p3-0.004, -6, 0)              // AMPLITUDE ENVELOPE FOR SUSTAIN OF THE SOUND
aatt      =         linseg:a(0, 0.004, 1, .01, 1)              // SOFT ATTACK
asig      =         asig*aenv*aatt

// HARD, SHORT ATTACK OF THE SOUND
aenv      =         linseg:a(1, 0.07, 0, .01, 0)               // AMPLITUDE ENVELOPE (FAST DECAY)
acps      =         expsega(400, 0.07, 0.001, 1, 0.001)        // FREQUENCY OF THE ATTACK SOUND. QUICKLY GLISSES FROM 400 Hz TO SUB-AUDIO
aimp      =         oscili(aenv, acps*octave(itune*0.25), gi_808_sine) // CREATE ATTACK SOUND

amix      =         ((asig*0.5)+(aimp*0.35))*ilevel*p5         // MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

          pan_verb_mix(amix, xchan:k("BD.pan", 0.5), xchan:k("BD.rvb", chnget:i("drums.rvb.default")))
          endin

// Snare Drum - From Iain McCurdy's TR-808.csd
          instr     SD                                         // SNARE DRUM

// SOUND CONSISTS OF TWO SINE TONES, AN OCTAVE APART AND A NOISE SIGNAL
idur      =         xchan("SD.decay", 1.0)
ilevel    =         xchan("SD.level", 1)
itune     =         xchan("SD.tune", 0)

ifrq      =         342                                        // FREQUENCY OF THE TONES
iNseDur   =         0.3 * idur                                 // DURATION OF THE NOISE COMPONENT
iPchDur   =         0.1 * idur                                 // DURATION OF THE SINE TONES COMPONENT
p3        =         iNseDur                                    // p3 DURATION TAKEN FROM NOISE COMPONENT DURATION (ALWATS THE LONGEST COMPONENT)

// SINE TONES COMPONENT
aenv1     =         expseg(1, iPchDur, 0.0001, p3-iPchDur, 0.0001) // AMPLITUDE ENVELOPE
apitch1   =         oscili(1, ifrq * octave(itune), gi_808_sine) // SINE TONE 1
apitch2   =         oscili(0.25, ifrq * 0.5 * octave(itune), gi_808_sine) // SINE TONE 2 (AN OCTAVE LOWER)
apitch    =         (apitch1+apitch2)*0.75                     // MIX THE TWO SINE TONES

// NOISE COMPONENT
aenv2     =         expon(1, p3, 0.0005)                       // AMPLITUDE ENVELOPE
anoise    =         noise(0.75, 0)                             // CREATE SOME NOISE
anoise    =         butbp(anoise, 10000*octave(itune), 10000)  // BANDPASS FILTER THE NOISE SIGNAL
anoise    =         buthp(anoise, 1000)                        // HIGHPASS FILTER THE NOISE SIGNAL
kcf       =         expseg(5000, 0.1, 3000, p3-0.2, 3000)      // CUTOFF FREQUENCY FOR A LOWPASS FILTER
anoise    =         butlp(anoise, kcf)                         // LOWPASS FILTER THE NOISE SIGNAL
amix      =         ((apitch*aenv1)+(anoise*aenv2))*ilevel*p5  // MIX AUDIO SIGNALS AND SCALE ACCORDING TO GUI 'Level' CONTROL

          pan_verb_mix(amix, xchan:k("SD.pan", 0.5), xchan:k("SD.rvb", chnget:i("drums.rvb.default")))
          endin

// Open High Hat - From Iain McCurdy's TR-808.csd
          instr     OHH                                        // OPEN HIGH HAT

idur      =         xchan("OHH.decay", 1.0)
ilevel    =         xchan("OHH.level", 1)
itune     =         xchan("OHH.tune", 0)
ioct      =         octave:i(itune)

kFrq1     =         296*ioct                                   // FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*ioct
kFrq3     =         365*ioct
kFrq4     =         348*ioct
kFrq5     =         420*ioct
kFrq6     =         835*ioct
p3        =         0.5*idur                                   // DURATION OF THE NOTE

// SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
// PITCHED ELEMENT
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0                   // AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                                       // PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                         // PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6                     // MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*ioct, 5000, 1                   // BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                                 // HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                                 // ...AND AGAIN
amix      =         amix*aenv                                  // APPLY THE AMPLITUDE ENVELOPE

// NOISE ELEMENT
anoise    noise     0.8, 0                                     // GENERATE SOME WHITE NOISE
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0                   // CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, p3-0.1, 9000             // CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                                // LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                               // HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                                // APPLY THE AMPLITUDE ENVELOPE

// MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*ilevel*p5*0.55

          pan_verb_mix(amix, xchan:k("OHH.pan", 0.5), xchan:k("OHH.rvb", chnget:i("drums.rvb.default")))
          endin

// Closed High Hat - From Iain McCurdy's TR-808.csd
          instr     CHH                                        // CLOSED HIGH HAT
idur      =         xchan("CHH.decay", 1.0)
ilevel    =         xchan("CHH.level", 1)
itune     =         xchan("CHH.tune", 0)
ioct      =         octave:i(itune)

kFrq1     =         296*ioct                                   // FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285*ioct
kFrq3     =         365*ioct
kFrq4     =         348*ioct
kFrq5     =         420*ioct
kFrq6     =         835*ioct
idur      =         0.088*idur                                 // DURATION OF THE NOTE
p3        =         limit:i(idur, 0.1, 10)                     // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)

iohh      =         nstrnum("OHH")
iactive   =         active(iohh)                               // SENSE ACTIVITY OF PREVIOUS INSTRUMENT (OPEN HIGH HAT)
          if iactive>0 then                                    // IF 'OPEN HIGH HAT' IS ACTIVE...
          turnoff2  iohh, 0, 0                                 // TURN IT OFF (CLOSED HIGH HAT TAKES PRESIDENCE)
          endif

// PITCHED ELEMENT
aenv      expsega   1, idur, 0.001, 1, 0.001                   // AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                                       // PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw                         // PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6                     // MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000*ioct, 5000, 1                   // BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                                 // HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                                 // ...AND AGAIN
amix      =         amix*aenv                                  // APPLY THE AMPLITUDE ENVELOPE

// NOISE ELEMENT
anoise    noise     0.8, 0                                     // GENERATE SOME WHITE NOISE
aenv      expsega   1, idur, 0.001, 1, 0.001                   // CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, idur-0.1, 9000           // CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                                // LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                               // HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                                // APPLY THE AMPLITUDE ENVELOPE

// MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*ilevel*p5*0.55

          pan_verb_mix(amix, xchan:k("CHH.pan", 0.5), xchan:k("CHH.rvb", chnget:i("drums.rvb.default")))
          endin

giTR808RimShot ftgen     0, 0, 1024, 10, 0.971, 0.269, 0.041, 0.054, 0.011, 0.013, 0.08, 0.0065, 0.005, 0.004, 0.003, \
                      0.003, 0.002, 0.002, 0.002, 0.002, 0.002, 0.001, 0.001, 0.001, 0.001, 0.001, 0.002, 0.001, 0.001

// Rimshot - From Iain McCurdy's TR-808.csd
          instr     Rimshot                                    // RIM SHOT

idur      =         xchan("Rimshot.decay", 1.0)
ilevel    =         xchan("Rimshot.level", 1)
itune     =         xchan("Rimshot.tune", 0)

idur      =         0.027*idur                                 // NOTE DURATION
p3        =         limit:i(idur, 0.1, 10)                     // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)

// RING
aenv1     expsega   1, idur, 0.001, 1, 0.001                   // AMPLITUDE ENVELOPE FOR SUSTAIN ELEMENT OF SOUND
ifrq1     =         1700*octave(itune)                         // FREQUENCY OF SUSTAIN ELEMENT OF SOUND
aring     oscili    1, ifrq1, giTR808RimShot, 0                // CREATE SUSTAIN ELEMENT OF SOUND
aring     butbp     aring, ifrq1, ifrq1*8
aring     =         aring*(aenv1-0.001)*0.5                    // APPLY AMPLITUDE ENVELOPE

// NOISE
anoise    noise     1, 0                                       // CREATE A NOISE SIGNAL
aenv2     expsega   1, 0.002, 0.8, 0.005, 0.5, idur-0.002-0.005, 0.0001, 1, 0.0001 // CREATE AMPLITUDE ENVELOPE
anoise    buthp     anoise, 800                                // HIGHPASS FILTER THE NOISE SOUND
kcf       expseg    4000, idur, 20                             // CUTOFF FREQUENCY FUNCTION FOR LOWPASS FILTER
anoise    butlp     anoise, kcf                                // LOWPASS FILTER THE SOUND
anoise    =         anoise*(aenv2-0.001)                       // APPLY ENVELOPE TO NOISE SIGNAL

// MIX
amix      =         (aring+anoise)*ilevel*p5*0.8

          pan_verb_mix(amix, xchan:k("Rimshot.pan", 0.5), xchan:k("Rimshot.rvb", chnget:i("drums.rvb.default")))
          endin

// Claves - From Iain McCurdy's TR-808.csd
          instr     Claves
idur      =         xchan("Claves.decay", 1.0)
ilevel    =         xchan("Claves.level", 1)
itune     =         xchan("Claves.tune", 0)

ifrq      =         2500*octave(itune)                         // FREQUENCY OF OSCILLATOR
idur      =         0.045   * idur                             // DURATION OF THE NOTE
p3        =         limit:i(idur, 0.1, 10)                     // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
aenv      expsega   1, idur, 0.001, 1, 0.001                   // AMPLITUDE ENVELOPE
afmod     expsega   3, 0.00005, 1, 1, 1                        // FREQUENCY MODULATION ENVELOPE. GIVES THE SOUND A LITTLE MORE ATTACK.
asig      oscili    -(aenv-0.001), ifrq*afmod, gi_808_sine, 0  // AUDIO OSCILLATOR
asig      =         asig * 0.4 * ilevel * p5                   // RESCALE AMPLITUDE

          pan_verb_mix(asig, xchan:k("Claves.pan", 0.5), xchan:k("Claves.rvb", chnget:i("drums.rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

          set_tempo(85)

          instr     P1
ibeat     =         p4

          hexplay("ffe00000", ibeat, "FM1", p3, in_scale(-2, 0), fade_in(9, 128) * ampdbfs(-12))

          hexplay("8208820a", ibeat, "Claves", p3, in_scale(-1, 0), fade_in(11, 128) * ampdbfs(-12))

          hexplay("0000000b", ibeat, "Rimshot", p3, in_scale(-1, 0), fade_in(8, 128) * ampdbfs(-12))

          hexplay("8000", ibeat, "OHH", p3, in_scale(-1, 0), fade_in(13, 128) * ampdbfs(-12))

          hexplay("7fff3fff", ibeat, "CHH", p3, in_scale(-1, 0), fade_in(7, 128) * ampdbfs(-12))

          hexplay("0808080c", ibeat, "SD", p3, in_scale(-1, 0), fade_in(6, 128) * ampdbfs(-12))

          hexplay("8", ibeat, "BD", p3, 0, fade_in(4, 128) * ampdbfs(-3))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
