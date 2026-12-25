<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-synths-drums-modern.csd: Synths and Drums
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
kwet      init      1                                  // Reverb, 0 to 2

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

// Claves - From Iain McCurdy's TR-808.csd
          instr     Claves
idur      =         xchan("Claves.decay", 1.0)
ilevel    =         xchan("Claves.level", 1)
itune     =         xchan("Claves.tune", 0)

ifrq      =         2500*octave(itune)                 // FREQUENCY OF OSCILLATOR
idur      =         0.045   * idur                     // DURATION OF THE NOTE
p3        =         limit:i(idur, 0.1, 10)             // LIMIT THE MINIMUM DURATION OF THE NOTE (VERY SHORT NOTES CAN RESULT IN THE INDICATOR LIGHT ON-OFF NOTE BEING TO0 SHORT)
aenv      expsega   1, idur, 0.001, 1, 0.001           // AMPLITUDE ENVELOPE
afmod     expsega   3, 0.00005, 1, 1, 1                // FREQUENCY MODULATION ENVELOPE. GIVES THE SOUND A LITTLE MORE ATTACK.
asig      oscili    -(aenv-0.001), ifrq*afmod, gi_808_sine, 0 // AUDIO OSCILLATOR
asig      =         asig * 0.4 * ilevel * p5           // RESCALE AMPLITUDE

          pan_verb_mix(asig, xchan:k("Claves.pan", 0.5), xchan:k("Claves.rvb", chnget:i("drums.rvb.default")))
          endin

          xchnset("rvb.default", 0.1)
          xchnset("drums.rvb.default", 0.1)

// ; THE PIECE

// ; Author: Steven Yi
// ; Date: 2021-03-30
// ; Description: Synths/Drums

          instr     S1

asig      =         vco2(p5, p4 * expon(1.05, p3, 1), 12)
asig      +=        vco2(p5, p4, 10)

asig      =         zdf_ladder(asig, cpsoct(linseg:a(13, .5, 3.5, p3, 3)), 10)

asig      *=        linen:a(3, .015, p3, .08)
asig      =         clip(asig, 0, .95)
asig      *=        0.3
          pan_verb_mix(asig, 0.5, 0.05)
          endin

          instr     S2

asig      =         vco2(p5, p4)
asig      +=        vco2(p5, p4 * 2)

ioct      =         octcps(p4)

asig      =         zdf_ladder(asig, cpsoct(linseg:a(ioct + .01, .03, min(14.2, ioct + 4), .5, ioct /2, p3, ioct/2)), 12)

asig      *=        linen:a(3, .015, p3, .08)
asig      =         clip(asig, 0, .95)
asig      *=        0.3
          pan_verb_mix(asig, 0.5, 0.3)
          endin

          set_tempo(128)

          instr     P1

          hexplay("c0", "S1", p3 * 2, in_scale(2, 4), fade_in(6, 128) * ampdbfs(xlin(phsm(8), -12, -30)))

          hexplay("ffc000", "S1", p3, in_scale(1, cycle(p4 % 128 %77 % 61 % 37 % 11 % 5, array(0,4,2,3,1))), \
                      fade_in(5, 128) * ampdbfs(xoscim(8, array(-20, -14))))

          hexplay("3fec0000", "S1", p3, in_scale(1, cycle(4 + p4 % 128 % 83 % 61 % 37 % 11 % 5, array(0,4,2,3,1))), \
                      fade_in(5, 128) * ampdbfs(xoscim(8, array(-20, -14))))

          hexplay("fffe", "S1", p3, in_scale(cycle(p4 % 77 % 17 % 11, array(-2,1,0)), \
                      ((p4 >> 2 # p4 & 7) % 11) + xoscb(2, array(0,4,2)) + xoscb(3.5, array(0, 2,1))), fade_in(5, \
                      128) * ampdbfs(xoscim(8, array(-18, -12))))

          hexplay("a22222222", "S2", p3, in_scale(0, ((p4 >> 2 # p4 & 7) % 11) + xoscb(2, array(0,4,2)) + xoscb(3.5, \
                      array(0, 2,1))), fade_in(7, 128) * ampdbfs(-16))

          hexplay("92", "Claves", p3, in_scale(-1, 0), fade_in(10, 128) * ampdbfs(-12))

          hexplay("08", "Clap", p3, in_scale(-1, 0), fade_in(9, 128) * ampdbfs(-12))

          hexplay("2", "CHH", p3, in_scale(-1, 0), fade_in(8, 128) * ampdbfs(-12))

          hexplay("8", "BD", p3, in_scale(-1, 0), fade_in(5, 128) * ampdbfs(-12))

          endin
</CsInstruments>
<CsScore>
i "ReverbMixer" 0  36
i "Clock"       0  36
i "FadeOutMix"  30 6
e 36
</CsScore>
</CsoundSynthesizer>
