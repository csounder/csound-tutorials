<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
// syl-autumn-meditation-modern.csd: Autumn Meditation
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

// Returns duration of time in given number of beats (quarter notes)
          opcode    beats, i, i
inumbeats xin
ibeatdur  =         divz(60, i(gk_tempo), -1)
          xout      ibeatdur * inumbeats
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

          instr     FBReverbMixer
kwet      init      1                              // Reverb, 0 to 2
al, ar    sbus_read 0

afb0      init      0
afb1      init      0

gi_reverb_mixer_on init      1

// ; dry and reverb send signals
a1, a2    sbus_read 0
a3, a4    sbus_read 1

al, ar    reverbsc  a3, a4, xchan:k("Reverb.fb", 0.7), xchan:k("Reverb.cut", 12000)

a1        =         tanh(a1 + al * kwet + afb0)
a2        =         tanh(a2 + ar * kwet + afb1)

kfb_amt   =         xchan:k("FB.amt", 0.9)
kfb_dur   =         xchan:k("FB.dur", 4.2) * 1000  // time in ms

afb0      =         vdelay(a1 * kfb_amt, kfb_dur, 10000)
afb1      =         vdelay(a2 * kfb_amt, kfb_dur, 10000)

kamp      =         xchan:k("Mix.amp", 1.0)
a1        *=        kamp
a2        *=        kamp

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

// ; FEEDBACK REVERB
// ; tempo synced for 4 beats
// ; -3 db amount for feedback

          chnset(beats(4), "FB.dur")
          chnset(ampdbfs(-3), "FB.amt")

// ; Recursive mode filter used to deal with modes at harmonic intervals
          opcode    remode, a, aiio
ain, ifreq, inum, icount xin

indx      =         (icount + 1)
imodefreq =         ifreq * indx                   // harmonic frequency
ioct      =         octcps(ifreq) - 4              // grabbing oct to use as multiplier for Q multiplier
imult     =         ioct / 10                      // lower frequency => higher Q => longer resonance
imax      =         min:i(inum, 72)                // limit to max 72 harmonics for CPU purposes

ibase     =         ifreq / imult
aout      =         mode(ain, imodefreq, ibase / indx) * ampdbfs(-indx/2) // adjust strength of mode

          if(icount < imax) then
aout      +=        remode(ain, ifreq, inum, indx)
          endif

          xout      aout
          endop

          instr     M1

ifreq     =         p4
iamp      =         p5

// ; EXCITATION SIGNAL (Saw + White Noise + Pink noise)
aimp      =         vco2(.5, ifreq)
aimp      =         pow(aimp, 4)
aimp      +=        random:a(-1, 1) * 0.05 * expseg(0.001, .01, 1, 0.1, 0.001)
aimp      +=        pinker() * 0.05
aimp      *=        iamp * .5 * expon(1, 0.05, 0.001)

// ; STRING
// ; bandlimit the number of modes
inum      =         int((sr / 2) / ifreq)
// print inum
asig      =         remode(aimp, ifreq, inum) * ampdbfs(-3)

// ; BODY
a1        =         asig * ampdbfs(-30)

a2        =         mode(a1, 610, 10)
a2        +=        mode(a1, 1100, 10)
a2        +=        mode(a1, 2130, 5)

asig      +=        a2

asig      =         dcblock2(asig)

asig      *=        linen:a(1, 0, p3, .01) * 1.9

          pan_verb_mix(asig, 0.5, 0.3)

          endin

// ; MELODY GENERATOR
          instr     Main
indx      =         p4
inn       =         cycle(p4 % 37 % 17 % 9, array(0, 7, 6, 4, 5, 3, 2))
ilen      =         rand(array(0.25, .5, 1, 4))
idur      =         beats(ilen)

          schedule("M1", 0, 4, in_scale(rand(array(-2,-1,0,1,2)), inn), ampdbfs(-13))

inext     =         (ilen == 4) ? beats(rand(array(4, 5, 6))) : idur
          if (times:i() < 32) then
          schedule(p1, inext, 0, p4 + 1)
          endif
          endin

          schedule("Main",0,0)
</CsInstruments>
<CsScore>
i "FBReverbMixer" 0  36
i "Clock"         0  36
i "FadeOutMix"    30 6
e 36
</CsScore>
</CsoundSynthesizer>
