<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-honk.csd: Honk
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 0dbfs = 1

gasendL, gasendR init      0

; MAPPING TO SCALE AMPLITUDES ACCORDING TO BOW PRESSURE (HIGHER BOW PRESSURES DEMAND AMPLITUDE ATTENUATIONS)
giPresScale ftgen     0, 0, 128*4, 16, 1, 78*4, 0, 1, 50*4, -1, 0.01

; UDO TO CONTAIN EXPLOSIONS IN AMPLITUDE
          opcode    AmpLimit, a, aiii
asig, imax, iatt, irel xin
krms      init      0
kGainCtrl init      1
          if krms>imax then
kGainCtrl limit     kGainCtrl - iatt, 0, 1
          else
kGainCtrl limit     kGainCtrl + irel, 0, 1
          endif
asig      =         asig * kGainCtrl
krms      rms       asig
          xout      asig
          endop

          instr     1                          ; WGBOWEDBAR INSTRUMENT
kporttime linseg    0, 0.001, 0.05             ; portamento time used to smooth value changes from widgets

gkamp     =         0.85                       ; Input: Amplitude, 0 to 1
gkvel     init      0.66                       ; Input: Velocity, 0 to 1

; BOW POSITION
gkpos     init      0.7                        ; Bowing position: Manual, 0 to 1
kpos      portk     gkpos, kporttime
gkPosModDep init      0.25                     ; Bowing position: Depth, 0 to 0.5
gkPosModRte init      3                        ; Bowing position: Rate, 0.01 to 50
          if gkPosModDep>0 then                ; if modulation depth greater than zero...
kPosMod   rspline   -gkPosModDep, gkPosModDep, gkPosModRte*0.5, gkPosModRte
kpos      limit     kpos + kPosMod, 0, 1
          endif

; BOW PRESSURE
gkbowpres init      0.45                       ; Bowing pressure: Manual, 0 to 1
kbowpres  portk     gkbowpres, kporttime
gkBowPresDep init      0.25                    ; Bowing pressure: Depth, 0 to 0.5
gkBowPresRte init      3.5                     ; Bowing pressure: Rate, 0.01 to 50
          if gkBowPresDep>0 then               ; if modulation depth greater than zero...
kBowPresMod rspline   -gkBowPresDep, gkBowPresDep, gkBowPresRte*0.5, gkBowPresRte
kbowpres  limit     kbowpres + kBowPresMod, 0, 1
          endif
iBowPresVel =         0                        ; Bowing pressure: Velocity, 0 to 1
iVelPres  =         iBowPresVel*p5/127         ; velocity to bow pressure
kbowpres  limit     kbowpres + iVelPres, 0, 1  ; limit to prevent out of range values that could result from the combination of manual, random and velocity control of bow pressure
kBowPresScale tablei    kbowpres, giPresScale, 1 ; read pressure amplitude scale value from table (n.b. higher bow pressure values demand amplitude scaling)
kBowPresScale portk     kBowPresScale, kporttime ; smooth changes in bow pressure amplitude scaling
kbowpres  scale     kbowpres, 0.2, 20.00       ; remap bow pressure value from 0 - 1 to 0.2 - 20

gkAEnv    init      0                          ; Input: Envelope, 0 to 1
gkAAttTim init      0.1                        ; Input: Attack time, 0 to 2
gkADecTim init      0.1                        ; Input: Decay time, 0.001 to 5
gkASusLev init      1                          ; Input: Sustain level, 0 to 1
gkARelTim init      0.1                        ; Input: Release time, 0 to 2

gkRvbSend init      0.2                        ; Output: Reverb send, 0 to 1
gkRvbSize init      0.6                        ; Output: Reverb size, 0.5 to 0.99
gkwidth   init      0.3                        ; Output: Width, 0 to 1

gkamp     portk     gkamp, kporttime

; AMPLITUDE ENVELOPE
          if i(gkAAttTim)>0 then               ; if zero attack time, skip attack stage in envelope
kAmpEnv   linsegr   0, i(gkAAttTim), 1, i(gkADecTim), i(gkASusLev), i(gkARelTim), 0
          else
kAmpEnv   linsegr   1, i(gkADecTim), i(gkASusLev), i(gkARelTim), 0 ; with attack stage
          endif
kAmpEnv   ntrpol    1, kAmpEnv, gkAEnv         ; mix of envelope influence: 0=no_envelope_influence 1=full_envelope_influence
aAmpEnv   interp    kAmpEnv
gkamp     =         gkamp * aAmpEnv            ; scale manual amplitude control with envelope

icps      =         cpsmidinn(p4)              ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
ivel      =         0+p5*(1-(0))/127           ; READ NOTE VELOCITY. WILL BE WITHIN THE RANGE 0 AND 1
iamp      =         i(gkvel)*(-4)*p5/127
gkamp     scale     gkamp, 0, 4
kamp      limit     iamp + gkamp, 0, 10

gkgain    init      0.95                       ; Feedback: Feedback, 0 to 1
gkconst   init      0.97                       ; Feedback: Discord, 0 to 1
kSwitch   changed   gkconst
          if kSwitch=1 then                    ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    UPDATE                     ; BEGIN A REINITIALISATION PASS FROM LABEL 'UPDATE'
          endif
UPDATE:
abowedbar wgbowedbar kamp, icps, kpos, kbowpres, gkgain, i(gkconst), 0, 0, 20
          rireturn                             ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES

; OUTPUT LEVEL CONTROL
gkOutGain init      0.5                        ; Output: Level, 0 to 10
aenv      linsegr   1, i(gkARelTim), 0         ; ANTI-CLICK ENVELOPE
abowedbar =         abowedbar * gkOutGain * aenv * kBowPresScale

; CALL THE AmpLimit UDO
; INPUT     | AMP_LIMIT | ATTACK | RELEASE
abowedbar AmpLimit  abowedbar, 0.9*0dbfs, 0.01, 0.01

; STEREO WIDENING
          if gkwidth>0 then
kRndDelL  rspline   0, 0.01*gkwidth, 0.4, 0.8
kRndDelR  rspline   0, 0.01*gkwidth, 0.4, 0.8
kRndDelL  limit     kRndDelL, 0, 0.01
kRndDelR  limit     kRndDelR, 0, 0.01
aRndDelL  interp    kRndDelL
aRndDelR  interp    kRndDelR
aL        vdelay    abowedbar, 0.1+(aRndDelL*1000), 0.1 + 10
aR        vdelay    abowedbar, 0.1+(aRndDelR*1000), 0.1 + 10

gasendL   =         gasendL + (aL * gkRvbSend)
gasendR   =         gasendR + (aR * gkRvbSend)
          outs      aL*4.8, aR*4.8
          else                                 ; WIDTH CONTROL IS ZERO (NO STEREO EFFECT)
gasendL   =         gasendL + (abowedbar * gkRvbSend)
gasendR   =         gasendR + (abowedbar * gkRvbSend)

          outs      abowedbar*4.8, abowedbar*4.8
          endif
          endin

          instr     99
aL, aR    reverbsc  gasendL, gasendR, gkRvbSize, 4000
          outs      aL*4.8, aR*4.8
          clear     gasendL, gasendR
          endin
</CsInstruments>
<CsScore>
i 99 0 14  ; REVERB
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
