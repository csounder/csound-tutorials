<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jou-pendulum-waves-2.csd: Pendulum Waves, All in One Instrument
; Iain McCurdy. From The Csound Catalog: The Csound Journal. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                                      ; the end
          event_i   "e", 0, 30
          endin

          instr     1                                         ; start pendulums
gkRefresh metro     32                                        ; refresh rate
gkFreqs[] init      12                                        ; array of pendulum frequency values
gkRestart init      0                                         ; Restart
gkMToPix  init      400                                       ; Mto pix, 10 to 5000
gkFreqs[0] =         49
gkFreqs[1] =         50
gkFreqs[2] =         51
gkFreqs[3] =         52
gkFreqs[4] =         53
gkFreqs[5] =         54
gkFreqs[6] =         55
gkFreqs[7] =         56
gkFreqs[8] =         57
gkFreqs[9] =         58
gkFreqs[10] =         59
gkFreqs[11] =         60
gkL12     =         ((60/(2*3.1415927*gkFreqs[11]))^2)*9.81   ; length of the last pendulum
iCount    =         0
loop:
          event_i   "i", 2+(iCount/100), 0, 3600, iCount
          loop_lt   iCount, 1, 12, loop
          endin

          instr     2                                         ; a pendulum
          if changed(gkRestart)==1 then                       ; if a restart trigger has been received
          reinit    RESTART                                   ; reinitialise from label
          endif
RESTART:
ix_OS     =         150                                       ; x position offset
iRad      =         7                                         ; radius of bob (visual only)
iInitAngle =         -75                                      ; Initial angle, -90 to 90
iInitAngle /=        -90                                      ; in radians
kSpeed    init      0.2                                       ; Speed, -10 to 10
kpause    init      0                                         ; Pause
ksync     init      0                                         ; Sync
kTrigAngle init      0                                        ; Trig angle, -90 to 90
kDamping  init      0                                         ; Damping, 0 to 0.1
          if changed(kTrigAngle)==1 then                      ; if sound trigger angle is changed...
Smsg      sprintfk  "rotate(%f, 1, 1)", -kTrigAngle/90 *1.57  ; create a new string for the Cabbage line widget
          chnset    Smsg, "TrigAngleID"                       ; send string to the widget to update its appearance
          endif
kFreq     =         gkFreqs[p4]                               ; read frequency value for this pendulum from array
kL        =         ((60/(2*3.1415927*kFreq))^2)*9.81         ; calculate length of pendulum
          if kpause==1 kgoto SKIP                             ; if pause button is on skip all further processes in this instrument
          if ksync==0 then                                    ; is sync button is off (follow normal behaviour)
kPeriod   =         2 * 3.1415927 * sqrt(kL/9.81) * (1/kSpeed) ; period of a pendulum swing - dependent upon pendulum length but not mass
          else
kPeriod   =         2 * 3.1415927 * sqrt(gkL12/9.81) * (1/kSpeed) ; sync is on: all pendulums use the same length value
          endif
kamp      init      iInitAngle                                ; amplitude initialised according to initial angle of swing set by widget
kamp      =         kamp / (1+(kDamping/kr))                  ; amplit; update elapsed time widget 8 times per secondude of swing, decreased by damping coefficient upon each k-cycle
kphs      poscil    kamp, 1/kPeriod, -1, 0.75                 ; pendulum phase
ktime     init      0                                         ; initialise elapsed time counter
          if metro:k(8)==1 then
          chnset    ktime, "time"                             ; send new time value to numberbox widget
          endif
          if ksync==0 then                                    ; if sync is off, (i.e. in sync-on mode, freeze elapsed time counter)
ktime     +=        kSpeed/kr                                 ; increment time (account for speed modulation)
          endif
Sident    sprintf   "bob_ident%d", p4+1                       ; generate a string for the ident name for this particular pendulum bob
          if gkRefresh==1 then                                ; if a (graphic) refresh trigger is received...
kx_pix    =         sin(3.1415927*kphs*0.5)*kL*gkMToPix       ; use trig to calculate x position for bob
ky_pix    =         cos(3.1415927*kphs*0.5)*kL*gkMToPix       ; use trig to calculate y position for bob
Smsg      sprintfk  "bounds(%d, %d, %d, %d)", kx_pix + ix_OS - (iRad*0.5), ky_pix -(iRad*0.5), iRad, iRad ; generate message for new position of widget
          chnset    Smsg, Sident                              ; send new position message to widget
          endif
          if trigger(kphs,kTrigAngle/90,2)==1 && timeinstk()!=1 then ; if pendulum is crossing the sound trigger line
icps      =         cpsmidinn(20+((p4+1)*6.717))              ; derive a sound frequency value from the length of the pendulum
          event     "i", 3, 0, 440/icps, icps                 ; trigger a sound event
          endif
SKIP:
          endin

          instr     3                                         ; a sound ping
aenv      expon     1, p3, 0.001
iamp      =         1/octcps(p4)
asig      poscil    iamp*aenv, p4
asig      *=        poscil:a(1, 300)
          outs      asig, asig
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1    0 36
</CsScore>
</CsoundSynthesizer>
