<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-drum-pads.csd: Eight Drum Pads
; Unknown author. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; sr set by host

gisine    ftgen     0, 0, 1024, 10, 1           ; A SINE WAVE
gicos     ftgen     0, 0, 65536, 9, 1, 1, 90    ; A COSINE WAVE

          instr     1

gkMOUSE_X chnget    "MOUSE_X"
gkMOUSE_Y chnget    "MOUSE_Y"
gkMOUSE_DOWN_LEFT chnget    "MOUSE_DOWN_LEFT"

ix1       =         10
iy1       =         10
          if (gkMOUSE_X > ix1) && (gkMOUSE_X < (ix1+200)) && (gkMOUSE_Y > iy1) && (gkMOUSE_Y < (iy1+200)) then
kinside1  =         1
          else
kinside1  =         0
          endif

          if kinside1 = 1 then
gkx       =         (gkMOUSE_X - ix1) / 200
gky       =         (gkMOUSE_Y - iy1) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 101, 0, 0.01, gkx, gky
          endif
ix2       =         220
iy2       =         10
          if (gkMOUSE_X > ix2) && (gkMOUSE_X < (ix2+200)) && (gkMOUSE_Y > iy2) && (gkMOUSE_Y < (iy2+200)) then
kinside2  =         1
          else
kinside2  =         0
          endif

          if kinside2 = 1 then
gkx       =         (gkMOUSE_X - ix2) / 200
gky       =         (gkMOUSE_Y - iy2) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 102, 0, 0.01, gkx, gky
          endif
ix3       =         430
iy3       =         10
          if (gkMOUSE_X > ix3) && (gkMOUSE_X < (ix3+200)) && (gkMOUSE_Y > iy3) && (gkMOUSE_Y < (iy3+200)) then
kinside3  =         1
          else
kinside3  =         0
          endif

          if kinside3 = 1 then
gkx       =         (gkMOUSE_X - ix3) / 200
gky       =         (gkMOUSE_Y - iy3) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 103, 0, 0.01, gkx, gky
          endif
ix4       =         640
iy4       =         10
          if (gkMOUSE_X > ix4) && (gkMOUSE_X < (ix4+200)) && (gkMOUSE_Y > iy4) && (gkMOUSE_Y < (iy4+200)) then
kinside4  =         1
          else
kinside4  =         0
          endif

          if kinside4 = 1 then
gkx       =         (gkMOUSE_X - ix4) / 200
gky       =         (gkMOUSE_Y - iy4) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 104, 0, 0.01, gkx, gky
          endif
ix5       =         10
iy5       =         220
          if (gkMOUSE_X > ix5) && (gkMOUSE_X < (ix5+200)) && (gkMOUSE_Y > iy5) && (gkMOUSE_Y < (iy5+200)) then
kinside5  =         1
          else
kinside5  =         0
          endif

          if kinside5 = 1 then
gkx       =         (gkMOUSE_X - ix5) / 200
gky       =         (gkMOUSE_Y - iy5) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 105, 0, 0.01, gkx, gky
          endif
ix6       =         220
iy6       =         220
          if (gkMOUSE_X > ix6) && (gkMOUSE_X < (ix6+200)) && (gkMOUSE_Y > iy6) && (gkMOUSE_Y < (iy6+200)) then
kinside6  =         1
          else
kinside6  =         0
          endif

          if kinside6 = 1 then
gkx       =         (gkMOUSE_X - ix6) / 200
gky       =         (gkMOUSE_Y - iy6) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 106, 0, 0.01, gkx, gky
          endif
ix7       =         430
iy7       =         220
          if (gkMOUSE_X > ix7) && (gkMOUSE_X < (ix7+200)) && (gkMOUSE_Y > iy7) && (gkMOUSE_Y < (iy7+200)) then
kinside7  =         1
          else
kinside7  =         0
          endif

          if kinside7 = 1 then
gkx       =         (gkMOUSE_X - ix7) / 200
gky       =         (gkMOUSE_Y - iy7) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 107, 0, 0.01, gkx, gky
          endif
ix8       =         640
iy8       =         220
          if (gkMOUSE_X > ix8) && (gkMOUSE_X < (ix8+200)) && (gkMOUSE_Y > iy8) && (gkMOUSE_Y < (iy8+200)) then
kinside8  =         1
          else
kinside8  =         0
          endif

          if kinside8 = 1 then
gkx       =         (gkMOUSE_X - ix8) / 200
gky       =         (gkMOUSE_Y - iy8) / 200
gky       expcurve  1-gky, 8
ktrig     trigger   gkMOUSE_DOWN_LEFT, 0.5, 0
          schedkwhen ktrig, 0, 0, 108, 0, 0.01, gkx, gky
          endif
          endin

          instr     101                         ; BASS DRUM
p3        =         2                           ; NOTE DURATION. SCALED USING GUI 'Decay' KNOB

; SUSTAIN AND BODY OF THE SOUND
kmul      transeg   0.2, p3*0.5, -15, 0.01, p3*0.5, 0, 0 ; PARTIAL STRENGTHS MULTIPLIER USED BY GBUZZ. DECAYS FROM A SOUND WITH OVERTONES TO A SINE TONE.
kbend     transeg   0.5, 1.2, -4, 0, 1, 0, 0    ; SLIGHT PITCH BEND AT THE START OF THE NOTE
asig      gbuzz     0.5, 50*semitone(kbend), 20, 1, kmul, gicos ; GBUZZ TONE
aenv      transeg   1, p3-0.004, -6, 0          ; AMPLITUDE ENVELOPE FOR SUSTAIN OF THE SOUND
aatt      linseg    0, 0.004, 1                 ; SOFT ATTACK
asig      =         asig*aenv*aatt

; HARD, SHORT ATTACK OF THE SOUND
aenv      linseg    1, 0.07, 0                  ; AMPLITUDE ENVELOPE (FAST DECAY)
acps      expsega   400, 0.07, 0.001, 1, 0.001  ; FREQUENCY OF THE ATTACK SOUND. QUICKLY GLISSES FROM 400 Hz TO SUB-AUDIO
aimp      oscili    aenv, acps, gisine          ; CREATE ATTACK SOUND

amix      =         ((asig*0.5)+(aimp*0.35))*p5 ; MIX SUSTAIN AND ATTACK SOUND ELEMENTS AND SCALE USING GUI 'Level' KNOB

aL, aR    pan2      amix, p4                    ; PAN THE MONOPHONIC SOUND
          outs      aL, aR                      ; SEND AUDIO TO OUTPUTS
          endin

          instr     102                         ; SNARE DRUM
; SOUND CONSISTS OF TWO SINE TONES, AN OCTAVE APART AND A NOISE SIGNAL
ifrq      =         342                         ; FREQUENCY OF THE TONES
iNseDur   =         0.3                         ; DURATION OF THE NOISE COMPONENT
iPchDur   =         0.1                         ; DURATION OF THE SINE TONES COMPONENT
p3        =         iNseDur                     ; p3 DURATION TAKEN FROM NOISE COMPONENT DURATION (ALWATS THE LONGEST COMPONENT)

; SINE TONES COMPONENT
aenv1     expseg    1, iPchDur, 0.0001, p3-iPchDur, 0.0001 ; AMPLITUDE ENVELOPE
apitch1   oscili    1, ifrq, gisine             ; SINE TONE 1
apitch2   oscili    0.25, ifrq*0.5, gisine      ; SINE TONE 2 (AN OCTAVE LOWER)
apitch    =         (apitch1+apitch2)*0.75      ; MIX THE TWO SINE TONES

; NOISE COMPONENT
aenv2     expon     1, p3, 0.0005               ; AMPLITUDE ENVELOPE
anoise    noise     0.75, 0                     ; CREATE SOME NOISE
anoise    butbp     anoise, 10000, 10000        ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 1000                ; HIGHPASS FILTER THE NOISE SIGNAL
kcf       expseg    5000, 0.1, 3000, p3-0.2, 3000 ; CUTOFF FREQUENCY FOR A LOWPASS FILTER
anoise    butlp     anoise, kcf                 ; LOWPASS FILTER THE NOISE SIGNAL
amix      =         ((apitch*aenv1)+(anoise*aenv2))*p5 ; MIX AUDIO SIGNALS AND SCALE ACCORDING TO GUI 'Level' CONTROL
aL, aR    pan2      amix, p4                    ; PAN THE MONOPHONIC AUDIO SIGNAL
          outs      aL, aR                      ; SEND AUDIO TO OUTPUTS
          endin

          instr     103                         ; OPEN HIGH HAT
kFrq1     =         296                         ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285
kFrq3     =         365
kFrq4     =         348
kFrq5     =         420
kFrq6     =         835
p3        =         0.5                         ; DURATION OF THE NOTE

; SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
; PITCHED ELEMENT
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0    ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                        ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw          ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6      ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000, 5000, 1         ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                  ; HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                  ; ...AND AGAIN
amix      =         amix*aenv                   ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                      ; GENERATE SOME WHITE NOISE
aenv      linseg    1, p3-0.05, 0.1, 0.05, 0    ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, p3-0.1, 9000 ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                 ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                 ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*p5*0.55
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND TO OUTPUTS
kactive   active    p1+1                        ; CHECK NUMBER OF ACTIVE INSTANCES OF CLOSED HIGH HAT INSTRUMENT
          if kactive>0 then                     ; IF HIGH-HAT CLOSED IS ACTIVE...
          turnoff                               ; TURN OFF THIS INSTRUMENT
          endif
          endin

          instr     104                         ; CLOSED HIGH HAT
kFrq1     =         296                         ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285
kFrq3     =         365
kFrq4     =         348
kFrq5     =         420
kFrq6     =         835
idur      =         0.088                       ; DURATION OF THE NOTE
p3        =         idur

iactive   active    p1-1                        ; SENSE ACTIVITY OF PREVIOUS INSTRUMENT (OPEN HIGH HAT)
          if iactive>0 then                     ; IF 'OPEN HIGH HAT' IS ACTIVE...
          turnoff2  p1-1, 0, 0                  ; TURN IT OFF (CLOSED HIGH HAT TAKES PRESIDENCE)
          endif

; PITCHED ELEMENT
aenv      expsega   1, idur, 0.001, 1, 0.001    ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                        ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw          ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6      ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000, 5000, 1         ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 5000                  ; HIGHPASS FILTER THE SOUND...
amix      buthp     amix, 5000                  ; ...AND AGAIN
amix      =         amix*aenv                   ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                      ; GENERATE SOME WHITE NOISE
aenv      expsega   1, idur, 0.001, 1, 0.001    ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    20000, 0.7, 9000, idur-0.1, 9000 ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                 ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                 ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*p5*0.55
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND TO OUTPUTS
          endin

          instr     105                         ; HIGH TOM
ifrq      =         200                         ; FREQUENCY
p3        =         0.5                         ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001           ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1      ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001            ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                   ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 400, 800, 1         ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100                 ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 1000                ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse            ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*p5
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND AUDIO TO OUTPUTS
          endin

          instr     106                         ; MID TOM
ifrq      =         133                         ; FREQUENCY
p3        =         0.6                         ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001           ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1      ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001            ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                   ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 400, 800, 1         ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100                 ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 600                 ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse            ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*p5
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND AUDIO TO OUTPUTS
          endin

          instr     107                         ; LOW TOM
ifrq      =         90                          ; FREQUENCY
p3        =         0.7                         ; DURATION OF THIS NOTE

; SINE TONE SIGNAL
aAmpEnv   transeg   1, p3, -10, 0.001           ; AMPLITUDE ENVELOPE FOR SINE TONE SIGNAL
afmod     expsega   5, 0.125/ifrq, 1, 1, 1      ; FREQUENCY MODULATION ENVELOPE. GIVES THE TONE MORE OF AN ATTACK.
asig      oscili    -aAmpEnv*0.6, ifrq*afmod, gisine ; SINE TONE SIGNAL

; NOISE SIGNAL
aEnvNse   transeg   1, p3, -6, 0.001            ; AMPLITUDE ENVELOPE FOR NOISE SIGNAL
anoise    dust2     0.4, 8000                   ; GENERATE NOISE SIGNAL
anoise    reson     anoise, 40, 800, 1          ; BANDPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 100                 ; HIGHPASS FILTER THE NOSIE SIGNAL
anoise    butlp     anoise, 600                 ; LOWPASS FILTER THE NOISE SIGNAL
anoise    =         anoise * aEnvNse            ; SCALE NOISE SIGNAL WITH AMPLITUDE ENVELOPE

; MIX THE TWO SOUND COMPONENTS
amix      =         (asig + anoise)*p5
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND AUDIO TO OUTPUTS
          endin

          instr     108                         ; CYMBAL
kFrq1     =         296                         ; FREQUENCIES OF THE 6 OSCILLATORS
kFrq2     =         285
kFrq3     =         365
kFrq4     =         348
kFrq5     =         420
kFrq6     =         835
p3        =         2                           ; DURATION OF THE NOTE

; SOUND CONSISTS OF 6 PULSE OSCILLATORS MIXED WITH A NOISE COMPONENT
; PITCHED ELEMENT
aenv      expon     1, p3, 0.0001               ; AMPLITUDE ENVELOPE FOR THE PULSE OSCILLATORS
ipw       =         0.25                        ; PULSE WIDTH
a1        vco2      0.5, kFrq1, 2, ipw          ; PULSE OSCILLATORS...
a2        vco2      0.5, kFrq2, 2, ipw
a3        vco2      0.5, kFrq3, 2, ipw
a4        vco2      0.5, kFrq4, 2, ipw
a5        vco2      0.5, kFrq5, 2, ipw
a6        vco2      0.5, kFrq6, 2, ipw
amix      sum       a1, a2, a3, a4, a5, a6      ; MIX THE PULSE OSCILLATORS
amix      reson     amix, 5000, 5000, 1         ; BANDPASS FILTER THE MIXTURE
amix      buthp     amix, 10000                 ; HIGHPASS FILTER THE SOUND
amix      butlp     amix, 12000                 ; LOWPASS FILTER THE SOUND...
amix      butlp     amix, 12000                 ; AND AGAIN...
amix      =         amix*aenv                   ; APPLY THE AMPLITUDE ENVELOPE

; NOISE ELEMENT
anoise    noise     0.8, 0                      ; GENERATE SOME WHITE NOISE
aenv      expsega   1, 0.3, 0.07, p3-0.1, 0.00001 ; CREATE AN AMPLITUDE ENVELOPE
kcf       expseg    14000, 0.7, 7000, p3-0.1, 5000 ; CREATE A CUTOFF FREQ. ENVELOPE
anoise    butlp     anoise, kcf                 ; LOWPASS FILTER THE NOISE SIGNAL
anoise    buthp     anoise, 8000                ; HIGHPASS FILTER THE NOISE SIGNAL
anoise    =         anoise*aenv                 ; APPLY THE AMPLITUDE ENVELOPE

; MIX PULSE OSCILLATOR AND NOISE COMPONENTS
amix      =         (amix+anoise)*p5*0.85
aL, aR    pan2      amix, p4                    ; PAN MONOPHONIC SIGNAL
          outs      aL, aR                      ; SEND TO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; bass drum 101, snare 102, open hat 103, closed hat 104, toms 105 to 107, cymbal 108: p4 = pan, p5 = level
i 101 0     1   0.5  0.7
i 101 0.75  1   0.5  0.7
i 101 1     1   0.5  0.7
i 102 0.5   1   0.45 0.6
i 102 1.5   1   0.45 0.6
i 104 0     0.2 0.6  0.35
i 104 0.25  0.2 0.6  0.35
i 104 0.5   0.2 0.6  0.35
i 104 0.75  0.2 0.6  0.35
i 104 1     0.2 0.6  0.35
i 104 1.25  0.2 0.6  0.35
i 104 1.5   0.2 0.6  0.35
i 103 1.75  0.5 0.6  0.35
i 108 0     3   0.7  0.4
i 101 2     1   0.5  0.7
i 101 2.75  1   0.5  0.7
i 101 3     1   0.5  0.7
i 102 2.5   1   0.45 0.6
i 102 3.5   1   0.45 0.6
i 104 2     0.2 0.6  0.35
i 104 2.25  0.2 0.6  0.35
i 104 2.5   0.2 0.6  0.35
i 104 2.75  0.2 0.6  0.35
i 104 3     0.2 0.6  0.35
i 104 3.25  0.2 0.6  0.35
i 104 3.5   0.2 0.6  0.35
i 103 3.75  0.5 0.6  0.35
i 101 4     1   0.5  0.7
i 101 4.75  1   0.5  0.7
i 101 5     1   0.5  0.7
i 102 4.5   1   0.45 0.6
i 102 5.5   1   0.45 0.6
i 104 4     0.2 0.6  0.35
i 104 4.25  0.2 0.6  0.35
i 104 4.5   0.2 0.6  0.35
i 104 4.75  0.2 0.6  0.35
i 104 5     0.2 0.6  0.35
i 104 5.25  0.2 0.6  0.35
i 104 5.5   0.2 0.6  0.35
i 103 5.75  0.5 0.6  0.35
i 101 6     1   0.5  0.7
i 101 6.75  1   0.5  0.7
i 101 7     1   0.5  0.7
i 102 6.5   1   0.45 0.6
i 102 7.5   1   0.45 0.6
i 104 6     0.2 0.6  0.35
i 104 6.25  0.2 0.6  0.35
i 104 6.5   0.2 0.6  0.35
i 104 6.75  0.2 0.6  0.35
i 104 7     0.2 0.6  0.35
i 104 7.25  0.2 0.6  0.35
i 104 7.5   0.2 0.6  0.35
i 103 7.75  0.5 0.6  0.35
i 105 7.25  1   0.2  0.6
i 106 7.5   1   0.5  0.6
i 107 7.75  1   0.8  0.6
i 101 8     1   0.5  0.7
i 101 8.75  1   0.5  0.7
i 101 9     1   0.5  0.7
i 102 8.5   1   0.45 0.6
i 102 9.5   1   0.45 0.6
i 104 8     0.2 0.6  0.35
i 104 8.25  0.2 0.6  0.35
i 104 8.5   0.2 0.6  0.35
i 104 8.75  0.2 0.6  0.35
i 104 9     0.2 0.6  0.35
i 104 9.25  0.2 0.6  0.35
i 104 9.5   0.2 0.6  0.35
i 103 9.75  0.5 0.6  0.35
i 108 8     3   0.7  0.4
i 101 10    1   0.5  0.7
i 101 10.75 1   0.5  0.7
i 101 11    1   0.5  0.7
i 102 10.5  1   0.45 0.6
i 102 11.5  1   0.45 0.6
i 104 10    0.2 0.6  0.35
i 104 10.25 0.2 0.6  0.35
i 104 10.5  0.2 0.6  0.35
i 104 10.75 0.2 0.6  0.35
i 104 11    0.2 0.6  0.35
i 104 11.25 0.2 0.6  0.35
i 104 11.5  0.2 0.6  0.35
i 103 11.75 0.5 0.6  0.35
i 101 12    1   0.5  0.7
i 101 12.75 1   0.5  0.7
i 101 13    1   0.5  0.7
i 102 12.5  1   0.45 0.6
i 102 13.5  1   0.45 0.6
i 104 12    0.2 0.6  0.35
i 104 12.25 0.2 0.6  0.35
i 104 12.5  0.2 0.6  0.35
i 104 12.75 0.2 0.6  0.35
i 104 13    0.2 0.6  0.35
i 104 13.25 0.2 0.6  0.35
i 104 13.5  0.2 0.6  0.35
i 103 13.75 0.5 0.6  0.35
i 101 14    1   0.5  0.7
i 101 14.75 1   0.5  0.7
i 101 15    1   0.5  0.7
i 102 14.5  1   0.45 0.6
i 102 15.5  1   0.45 0.6
i 104 14    0.2 0.6  0.35
i 104 14.25 0.2 0.6  0.35
i 104 14.5  0.2 0.6  0.35
i 104 14.75 0.2 0.6  0.35
i 104 15    0.2 0.6  0.35
i 104 15.25 0.2 0.6  0.35
i 104 15.5  0.2 0.6  0.35
i 103 15.75 0.5 0.6  0.35
i 105 15.25 1   0.2  0.6
i 106 15.5  1   0.5  0.6
i 107 15.75 1   0.8  0.6
e
</CsScore>
</CsoundSynthesizer>
