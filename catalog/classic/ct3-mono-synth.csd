<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-mono-synth.csd: A Mono Synth with Real Legato
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; MidiMonoSyn, Version A: 1 osc, 1 filter, pitch and vel portamento

; values for synthstate to keep track of what's happening

gk1_active init      0      ; *** global active notes counter
gk1_synstate init      5
gk1_frq   init      440     ; *** used to transmit note pitch in cps

          instr     1       ; *** default midi controlled instrument

krelflag  init      0

; Control Env: should stay at one until release stage and then be less than one
; This is only used to determine when we hit the release stage.
; strt att  sus  rel end
kcontrolenv linsegr   1, 0.001, 1, .01, 0

; Get the midi note number and transmit it
ifrq      =         cpsmidinn(p4)
gk1_frq   init      ifrq

; Turn the note on

; Increment kactive and gk1_active on init pass only
iactive   init      i( gk1_active )
iactive   init      iactive + 1
gk1_active init      iactive

; If this is the only active note, we have a new detached note
isynstate init      5
isynstate init      ( iactive == 1 ? 1 : isynstate )
isynstate init      ( iactive >  1 ? 3   : isynstate )
gk1_synstate init      isynstate

; Synstate is updated by the main instr.

; If the control env has dipped below 1, we're in the release stage.
; Trigger the release flag, decrement active notes, and then wait to end.

          if ( ( kcontrolenv >= 1 ) || ( krelflag == 1 ) ) kgoto Continue

; This section will only execute once.
gk1_active =         gk1_active - 1
gk1_synstate =         ( gk1_active == 0 ? 5 : gk1_synstate )

; Flag that indicates we've already begun the release
; Used above to make sure this happens once only
krelflag  =         1

Continue:

          endin

; dummy instruments to catch midi garbage on any other channels
; These are necessary so that other channels don't turn off the main instr

          instr     128
          endin

          instr     130

; Control variable initialization. Change these as desired

; The stuff here can be turned into real time controls in later versions

iampatt   init      0.2
iampdec   init      0.3
iampsus   init      0.5
iamprel   init      1.0
iampmute  init      0.005   ; *** time to damp previous note

idetfrqprt init      0.001  ; *** pitch portamento for non legato
ilegfrqprt init      0.2    ; *** pitch portamento time for legato

kvolume   init      .61     ; *** amp value for full velocity. ( 1 )

; Variable initialization. This only happens once. Don't change these.

kampenv   init      0       ; *** amp env starts at 0
kamprelenv init      0.001  ; *** release env starts at 0 so we hear silence
kamp      init      0.001   ; *** final kamp ( either main env or rel env )
kfrq      init      440     ; *** need some dummy starting pitch

ifrqprt   init      0.001   ; *** meaningless initialization

; Note, gk1_synstate tells us what is happening.
; It only lasts for one kpass for new notes.

; New Note section:

; For a new detached note we need to restart the envelopes and the portamento ramps.
; For a new legato note we restart the portamento ramps, but not the envelopes.

; The reinit code only affects anything on a reinit pass, else it is ignored.
; However the reinit section must also enclose the envelope code so it restarts.
; When we are not actually reiniting, we pass through the envelope code as well.

; Amp env section

; if we are in a release stage, skip to release env section
          if ( gk1_synstate == 5 || gk1_synstate == 6 ) kgoto ReleaseSection

; If this is the first kpass of a new detached note, kgoto to the NewAmpEnv reinit
; On all other passes we must continue to the AmpEnv section

          if ( gk1_synstate == 1 ) kgoto NewAmpEnv
          kgoto AmpEnv

; The reinit section. We only get here on a new detached note.
NewAmpEnv:

; on a new detached note we must reinit the envelopes
          reinit    NewAmpEnv

; freezing of any controls for detached notes goes here, ie env values

; freeze last amp value, new env starts from there.
iampstrt  init      i( kamp )

; The actual amp env section, we get here on both reinit and continuing passes
; However, the reinit pass *restarts* the envelope.
AmpEnv:

; Amp envelope section, we must hit this on all passes

; Envelope starts from the last value used, 0.001 if a note finished the release
; Envelope just ends parked on the sus level.
; Uncomment whichever version of the env you want to use

; "String damping" version of the env
; quickly goes to 0.001 before the attack
kampenv   linseg    iampstrt, iampmute, 0.001, iampatt, 1, iampdec, iampsus, 1, iampsus

; "Continuous sound" version of the env
; env starts from last value. long release time will change slope of attack
; kampenv linseg iampstrt, iampatt, 1, iampdec, iampsus, 1, iampsus

; End the reint pass for the NewAmpEnv
; ( This has no effect during non reinit passes )
          rireturn

; skip the release section
          kgoto DoneAmpControl

; The Release Envelope section.

; The release env starts from the last amp value used, and closes to 0.0001
; Between notes ( after release time ) it is held at 0.0001 so we hear silence.

; On the first kpass of a release we do the reinit section and the release env code.
; On subsequent kpasses we hop ahead to the release env code.

ReleaseSection:

          if ( gk1_synstate == 5 ) kgoto NewRelease
          kgoto Releasing

NewRelease:

          reinit    NewRelease

; freeze the ampenv starting points here
iampstrt  init      i( kamp )

Releasing:

; release env starts from last amp value used and parks on 0.0001
kamprelenv expseg    iampstrt, iamprel, 0.0001, 1, 0.0001

          rireturn

; ( label we hop to when skipping the release code )
DoneAmpControl:

; Pitch and Velocity portamento section

; We have finished the env code. Now we do the pitch ramp code
; Note: we should be here on all passes, even release passes, as we might
; play a very short note with a long port time, and have the pitch still
; be gliding during the release stage.

; On either new detached or new legato notes, we must reinit the frq ramps
; We merely choose which port time to use based on detached or legato
          if ( gk1_synstate == 1 || gk1_synstate == 3 ) kgoto NewFrq

; on all other passes continue the pitch ramps
          kgoto FrqRamp

NewFrq:

; start the reinit pass from NewFrq
          reinit    NewFrq

; freeze the starting pitch for the portamento
; the start pitch is the last used pitch from the previous note
; this is working
ifrqstrt  init      i( kfrq )

; choose which portamento speed to use
isynstate init      i( gk1_synstate )
ifrqprt   =         ( isynstate == 1 ? idetfrqprt : ilegfrqprt )

; Freeze the destination pitch from the global pitch control
; This line is different from the other versions
ifrqdest  init      i( gk1_frq )

; we get here on all passes, including the reinit ones
FrqRamp:

; the pitch ramp straightens out on the destination pitch
kfrq      expseg    ifrqstrt, ifrqprt, ifrqdest, 1, ifrqdest

; end the NewFrq reinit pass
          rireturn

; Sound Section

; The envelopes and pitch ramps have been generated, now we make some noise.

; Three detuned oscillators so we can hear beating
asig1     oscil     0.33, kfrq, 1
asig2     oscil     0.33, kfrq * 0.995, 2
asig3     oscil     0.33, kfrq * 1.005, 3

; Combine the oscillators
asigcomp  =         asig1 + asig2 + asig3

; choose which envelope we should use based on gk1_synstate
kamp      =         ( gk1_synstate == 5 || gk1_synstate == 6 ? kamprelenv : kampenv )

; amplify using linear interpolation of the envelope for smoothness
asigout   =         asigcomp * a(kamp) * kvolume

; output the signal
          outs      asigout, asigout

; debugging stuff, uncomment this to watch the parser in action
; printks "Active notes:  %5.0f  ", 0.2, gk1_active
; printks "Synstate:  %5.0f \\n", 0.2, gk1_synstate

; Update the synstate.

gk1_synstate =         ( gk1_synstate == 1 ? 2 : gk1_synstate )
gk1_synstate =         ( gk1_synstate == 3 ? 4 : gk1_synstate )
gk1_synstate =         ( gk1_synstate == 5 ? 6 : gk1_synstate )

; That's it!

          endin
</CsInstruments>
<CsScore>
; a simple additive synthesis waveform for this example
f 1 0 4096 10 1.0 0.2 0.85 0.15 0.7 0.1 0.55 0.05 0.4 0.0 0.25 0.0 0.1
f 2 0 4096 10 1.0 0.3 0.7 0.25 0.6 0.2 0.5 0.1 0.4 0.05 0.3 0.0 0.2
f 3 0 4096 10 1.0 0.1 0.9 0.08 0.7 0.06 0.5 0.04 0.3 0.02 0.1 0.01 0.05

; turn on the instrument, for some reason ihold won't work with reinits
i 130 0 25

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
