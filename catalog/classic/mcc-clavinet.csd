<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-clavinet.csd: Clavinet D6
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL        | WIDTH | HEIGHT | X | Y

; SWITCHES        ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkbrilliant init      1                       ; Brilliant
gktreble  init      1                         ; Treble

gkmedium  init      1                         ; Medium
gksoft    init      1                         ; Soft

gkC_D     init      1                         ; C/D

gkA_B     init      1                         ; A/B

; VALUE_DISPLAY_BOXES   WIDTH | HEIGHT | X | Y

iscal     ftgen     0, 0, 1024, -16, 20, 1024, -8, 0
; SLIDERS      MIN | MAX | EXP | TYPE | DISP | WIDTH | HEIGHT | X | Y
gklevel   init      0.5                       ; Level, 0 to 1
; KNOBS       MIN    | MAX | EXP|  TYPE |  DISP    | WIDTH | X  | Y
gkfco1    init      2500                      ; Band 1: Cutoff, 50 to 5000
gkgain1   init      3                         ; Band 1: Gain, 0.5 to 30
gkQ1      init      1.25                      ; Band 1: Q, 0.5 to 30
gkfco2    init      1000                      ; Band 2: Cutoff, 50 to 5000
gkgain2   init      2.3                       ; Band 2: Gain, 0.5 to 30
gkQ2      init      1                         ; Band 2: Q, 0.5 to 30
gkfco3    init      500                       ; Band 3: Cutoff, 50 to 5000
gkgain3   init      1.3                       ; Band 3: Gain, 0.5 to 30
gkQ3      init      1                         ; Band 3: Q, 0.5 to 30
gkfco4    init      200                       ; Band 4: Cutoff, 50 to 5000
gkgain4   init      1.4                       ; Band 4: Gain, 0.5 to 30
gkQ4      init      2                         ; Band 4: Q, 0.5 to 30
gkpickA   init      0.25                      ; Set A: Pick, 0 to 1
gkModA    init      0.03                      ; Set A: Modulation, 0 to 0.5
gkRateA   init      0.2                       ; Set A: Rate, 0.001 to 20
gkEnvA    init      0                         ; Set A: Envelope, 0 to 0.5
gkTimeA   init      0.05                      ; Set A: Time, 0 to 0.5
gkpickB   init      0.07                      ; Set B: Pick, 0 to 1
gkModB    init      0.03                      ; Set B: Modulation, 0 to 0.5
gkRateB   init      0.15                      ; Set B: Rate, 0.001 to 20
gkEnvB    init      0                         ; Set B: Envelope, 0 to 0.5
gkTimeB   init      0.05                      ; Set B: Time, 0 to 0.5
gkRelAmpl init      2                         ; Amplitude, 0 to 20
gkRelTone init      1000                      ; Tone, 100 to 8000
gkRelDTime init      0.01                     ; D time, 0.001 to 1
gkRelDamp init      0.95                      ; Damp, 0.1 to 0.99
gkRelATime init      0.05                     ; A time, 0.01 to 2
gkplk     init      0.005                     ; Pluck, 0 to 1
gkSusDamp init      0                         ; Damp 2, 0 to 1
gkHPF     init      0                         ; Filter: Highpass, 0 to 16
gkLPF     init      72                        ; Filter: Lowpass, 1 to 72
gkinharm  init      0                         ; Inharmonicity, -0.99 to 0.99
; SET_INITIAL_VALUES VALUE | HANDLE

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE

; table used to map of note played to bridge relection
girefl    ftgen     0, 0, 128, -27, 0, 0.4, 36, 0.4, 72, 0.01, 127, 0.01
gisine    ftgen     0, 0, 4096, 10, 1
gitri     ftgen     0, 0, 4096, 7, 0, 1024, 1, 2046, -1, 1024, 0
          opcode    FreqShifter, a, aki
ain, kfshift, ifn xin                         ; READ IN INPUT ARGUMENTS
areal, aimag hilbert   ain                    ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
          xout      aFS                       ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop
          instr     1
ibrilliant init      i(gkbrilliant)           ; filter switch
itreble   init      i(gktreble)               ; filter switch
imedium   init      i(gkmedium)               ; filter switch
isoft     init      i(gksoft)                 ; filter switch
iC_D      init      i(gkC_D)                  ; single/dual pickup selector
iA_B      init      i(gkA_B)                  ; neck/bridge pickup selector
icps      =         cpsmidinn(p4)             ; cps read from midi
inum      =         p4                        ; note number read from midi
ivel      =         0+p5*(1-(0))/127          ; velocity read from midi
; pluck position is an i-rate variable so a mechanism is created to re-initialise the instrument if it is changed in realtime
ktrig     changed   gkplk                     ; if GUI knob changes, generate a trigger
          if ktrig==1 then                    ; if triggered...
          reinit    UPDATE                    ; reinitialise...
          endif
UPDATE:                                       ; ...from here (until the end of the instrument)
iplk      =         i(gkplk)                  ; cast k-rate pluck position to i-rate variable
; string vibration damping / reflectivity
irefl     table     inum, girefl              ; read reflectivity for this note from function table (lower notes will experience more damping)
iRelDTime init      i(gkRelDTime)             ; release damping time: time for damping state to be established
iRelDamp  init      i(gkRelDamp)              ; amount of damping upon release
krefl     linsegr   irefl, iRelDTime, iRelDamp ; upon note release vibrations are damped quickly and dramatically
krefl     limit     krefl+gkSusDamp, 0.001, 0.999 ; limit possible values for reflection/damping to prevent out of range values
iamp      =         ivel*0.3
kenv      expseg    1, 0.01, 0.001, 1, 0.001  ; create an amplitude envelope for the noise burst
axcite    pinkish   kenv-0.001                ; create a pink noise signal
axcite    tone      axcite, icps*2
krelease  release                             ; sense release of note
iRelAmpl  init      i(gkRelAmpl)              ; release pluck amplitude
iRelTone  init      i(gkRelTone)              ; tone of the release pluck
          if krelease==1 then                 ; if key is released...
axcite    mpulse    iRelAmpl, 0               ; audio impulse is created as an implementation of the release pluck impulse
axcite    butlp     axcite, iRelTone          ; lowpass filter the impulse
          endif

iEnvA     init      i(gkEnvA)                 ; pickup position envelope modulation depth
iEnvB     init      i(gkEnvB)
iTimeA    init      i(gkTimeA)                ; pickup position envelope modulation time
iTimeB    init      i(gkTimeB)
kenv1     transeg   iEnvA, iTimeA, -4, 0      ; envelope applied to the pickup position (pickup A)
kenv2     transeg   iEnvB, iTimeB, -4, 0      ; envelope applied to the pickup position (pickup B)
kmod1     oscili    gkModA, gkRateA, gitri    ; lfo used to modulate pickup position (pickup A)
kmod2     oscili    gkModB, gkRateB, gitri    ; lfo used to modulate pickup position (pickup B)
kpickA    limit     gkpickA + kmod1 + kenv1, 0, 1 ; consolidate pickup position between fixed value, lfo and envelope. Also protect against out of range values. (pickup A)
kpickB    limit     gkpickB + kmod2 + kenv2, 0, 1 ; consolidate pickup position between fixed value, lfo and envelope. Also protect against out of range values. (pickup B)
iinharm   init      i(gkinharm)               ; inharmonicity of the tone. negative values compress the spectrum, positive values expand it. Compensation will be applied to the fundemental so that it will remain consistent.
iFShift   =         icps*iinharm              ; amount of frequency shift (in CPS)
a1        repluck   iplk, iamp, icps, kpickA, krefl, axcite ; employ plucked string model (pickup A)
a2        repluck   iplk, iamp, icps, kpickB, krefl, axcite ; employ plucked string model (pickup B)
          if(iinharm!=0) then                 ; only apply frequency shifting if inharmonicity is anything other than zero
a1        FreqShifter a1, iFShift, gisine     ; call frequency shifting UDO
a2        FreqShifter a2, iFShift, gisine
          endif
          if(iC_D==0&&iA_B==0) then           ; CA - neck pickup only
asig      =         a1
          elseif(iC_D==0&&iA_B==1) then       ; CB - bridge pickup only
asig      =         a2
          elseif(iC_D==1&&iA_B==0) then       ; DA - both pickups in phase
asig      =         a1 + a2
          elseif(iC_D==1&&iA_B==1) then       ; DB - both pickups. Pickup B 180 degrees out of phase
asig      =         a1 - a2
          endif
; velocity to brightness
icf       =         (ivel*6)+8                ; cutoff frequency in 'oct' format
asig      butlp     asig, cpsoct(icf)         ; lowpass filter audio signal
amix      =         0                         ; audio mix of filter outputs (reset to silence upon each iteration)
          if(ibrilliant==1) then              ; if 'brilliant' selected...
afilt     rbjeq     asig, gkfco1, 1, gkQ1, 1, 4 ; bandpass filter sound
amix      =         amix + (afilt * gkgain1)  ; add a scaled amount of filtered signal to filter mix signal
          endif
          if(itreble==1) then                 ; if 'treble' selected...
afilt     rbjeq     asig, gkfco2, 1, gkQ2, 1, 4 ; bandpass filter sound
amix      =         amix + (afilt * gkgain2)  ; add a scaled amount of filtered signal to filter mix signal
          endif
          if(imedium==1) then                 ; if 'medium' selected...
afilt     rbjeq     asig, gkfco3, 1, gkQ3, 1, 4 ; bandpass filter sound
amix      =         amix + (afilt * gkgain3)  ; add a scaled amount of filtered signal to filter mix signal
          endif
          if(isoft==1) then                   ; if 'soft' selected...
afilt     rbjeq     asig, gkfco4, 1, gkQ4, 1, 4 ; bandpass filter sound
amix      =         amix + (afilt * gkgain4)  ; add a scaled amount of filtered signal to filter mix signal
          endif
          if((ibrilliant + itreble + imedium + isoft)==0) then ; if no filters selected...
amix      =         asig                      ; ...just send unfiltered audio to filter section output
          endif
          if gkHPF>0 then                     ; if HPF control is greater than 1...
kcf       limit     icps*gkHPF, 20, sr/2      ; prevent out of range values which would cause the filter to 'blow up'
amix      buthp     amix, kcf                 ; filter tone relative to note fundemental
          endif
          if gkLPF<72 then                    ; if LPF control is greater than 1...
kcf       limit     icps*gkLPF, 20, sr/2      ; prevent out of range values which would cause the filter to 'blow up'
amix      butlp     amix, kcf                 ; filter tone relative to note fundemental
          endif
; release envelope
iRelATime init      i(gkRelATime)             ; amplitude release time
aenv      linsegr   1, iRelATime, 0           ; amplitude release envelope (senses key release before entering final/only segment)
; output signal
aout      =         amix * aenv * gklevel     ; apply release envelope and level control
          outs      aout, aout                ; send audio to outputs
          endin
</CsInstruments>
<CsScore>
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
