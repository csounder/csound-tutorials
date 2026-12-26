<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-soft-gate.csd: Noise Gate
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giExp1    ftgen     0, 0, 129, -25, 0, 0.0001, 128, 1.0 ; TABLE FOR EXP SLIDER

          instr     1
kgain     init      0.65                     ; Input gain control, 0 to 5
katt      init      0.004                    ; Attack time, 0.0001 to 2
krel      init      0.036                    ; Release time, 0.0001 to 2
kthresh   =         0.75                     ; Gate threshold, 0 to 1
kthresh   tablei    kthresh, giExp1, 1

aL        diskin2   "fox.wav", 1, 0, 1       ; the live input
aR        =         aL
aL        =         aL * kgain               ; AUDIO SIGNALS ARE SCALED BY THE FLTK GAIN CONTROL
aR        =         aR * kgain               ; AUDIO SIGNALS ARE SCALED BY THE FLTK GAIN CONTROL
afollow   follow2   aL, katt, krel           ; CREATE A AMPLITUDE FOLLOWING UNIPOLAR SIGNAL
kfollow   downsamp  afollow                  ; DOWNSAMPLE TO CREATE A K-RATE VERSION OF THE AMPLITUDE FOLLOWING SIGNAL
kmeter    portk     kfollow, .05             ; SMOOTH THE MOVEMENT OF THE AMPLITUDE FOLLOWING SIGNAL - THIS WILL MAKE THE METERS EASIER TO VIEW
ktrig     changed   kmeter                   ; IF THE AMPLIUDE FOLLOWING SIGNAL CHANGES GENERATE A TRIGGER SIGNAL (A MOMENTARY '1' VALUE)
          if ktrig == 1 then

          endif

kgate     =         (kfollow < kthresh?0 : 1)  ; CREATE A GATE SIGNAL (EITHER 1 OR ZERO DEPENDING UPON COMPARISON WITH THE THRESHOLD VALUE
kgate     port      kgate, .01               ; SMOOTH THE OPENING AND CLOSING OF THE GATE TO PREVENT CLICKS
          outs      aL*kgate, aR*kgate       ; SEND AUDIO TO THE OUTPUTS AND APPLY THE GATING SIGNAL
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 30  ; INSTRUMENT 1 PLAYS FOR 1 HOUR (AND KEEPS PERFORMANCE GOING)
</CsScore>
</CsoundSynthesizer>
