<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-granulation-schedk.csd: A Granulator from schedkwhen
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE

; BORDERS    TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; TEXT BOXES        TYPE | FONT | SIZE | WIDTH | HEIGHT | X |  Y

; COLOURIZE PANELS  RED | GREEN | BLUE |  HANDLE

; BUTTONS                                                ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | I | STARTTIM | DUR | p4 | p5
gkOnOff   init      1                               ; On/Off(MIDI)
gkRvbOnOff init      1                              ; On/Off
gkRMOnOff init      1                               ; On/Off
gkBPFOnOff init      1                              ; On/Off
gkFiltOnOff init      1                             ; On/Off

; VALUATOR OUTPUT DISPLAY BOXES    WIDTH | HEIGHT |  X   | Y

; SLIDERS                    MIN   |   MAX   |   EXP | TYPE |   DISP     | WIDTH | HEIGHT |  X  | Y
gkgain    init      0.3                             ; Output amplitude, 0 to 1
gkampdepth init      0                              ; Amplitude random offset, 0 to 1
gkwidth   init      .25                             ; Random panning amount, 0 to .5
gkptr     init      .5                              ; Grain pointer: Pointer, 0 to 1
gkptr_OS  init      .00263                          ; Grain pointer: Offset, 0 to .5
gkLFOamp  init      1                               ; Grain pointer: Pointer LFO amplitude, 0 to 1
gkLFOfrq  init      .0025                           ; Grain pointer: Pointer LFO frequency, .00001 to 1
gkGPS     init      100                             ; Grain density and grain size: Grains per Second, 0.5 to 1000
gkgap_OS  init      0.838                           ; Grain density and grain size: Gap jitter, 0 to 2
gkdurMin  init      .6                              ; , .003 to 1
gkdurMax  init      .6                              ; Grain density and grain size: Duration, .003 to 1
gkatt     init      .4                              ; Grain envelope: Attack, .0001 to 0.999
gkdec     init      .5                              ; Grain envelope: Decay, .0001 to 0.999
gkEnvType init      0                               ; Grain envelope: Envelope lin:exp, 0 to 1
gkoct     init      0                               ; Grain pitch: Pitch (oct), -3 to 3
gkrndoctavemin init      -2                         ; , -3 to 3
gkrndoctavemax init      0                          ; Grain pitch: Random octave, -3 to 3
gkpchosrange init      0                            ; Grain pitch: Pitch Offset Range (Octaves), 0 to 3
gkRMmix   init      0                               ; Grain-by-grain ring modulation: Mix, 0 to 1
gkRMfreqmin init      500                           ; , 1 to 10000
gkRMfreqmax init      8000                          ; Grain-by-grain ring modulation: Random ring modulation frequency, 1 to 10000
gkBPFmix  init      0                               ; Grain-by-grain band-pass filtering: Mix, 0 to 1
gkBPFcutmin init      6                             ; , 4 to 14
gkBPFcutmax init      14                            ; Grain-by-grain band-pass filtering: Cutoff, 4 to 14
gkBPFbwmin init      0.005                          ; , 0.001 to 10
gkBPFbwmax init      0.01                           ; Grain-by-grain band-pass filtering: Bandwidth, 0.001 to 30
gkBPFgain init      19                              ; Grain-by-grain band-pass filtering: Gain, 0 to 30
gkHPFcf   init      20                              ; Global filtering: Highpass cutoff, 20 to 20000
gkLPFcf   init      20000                           ; Global filtering: Lowpass cutoff, 20 to 20000
gkRvbDryWet init      .4                            ; Reverb: Mix, 0 to 1
gkfblvl   init      .9                              ; Reverb: Size, 0 to 1
gkfco     init      10000                           ; Reverb: Cutoff, 20 to 20000
; SET INITIAL VALUES FOR VALUATORS

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; RECORD OUTPUT PANEL
; BUTTONS                         LABEL       | ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE | INS | STARTTIM | DUR
gkfileopen init      0                              ; File open
gkrecord  init      0                               ; Record

gasendL   init      0                               ; INITIALIZE GLOBAL AUDIO VARIABLES USED TO SEND AUDIO FROM GRAIN RENDERING INSTRUMENT
gasendR   init      0                               ; INITIALIZE GLOBAL AUDIO VARIABLES USED TO SEND AUDIO FROM GRAIN RENDERING INSTRUMENT
gifn      =         1                               ; THE FUNCTION TABLE NUMBER OF THE SOURCE SOUND FILE FOR GRANULATION
          instr     1                               ; GRAIN TRIGGERING INSTRUMENT (ALWAYS ON)
iMIDIActiveValue =         1                        ; IF MIDI ACTIVATED
iMIDIflag =         (p4 > 0 ? 1 : 0)                ; IF FLTK ACTIVATED

icps      =         (p4 > 0 ? cpsmidinn(p4) : 220)  ; READ MIDI PITCH VALUES - THIS VALUE CAN BE MAPPED TO GRAIN DENSITY AND/OR PITCH DEPENDING ON THE SETTING OF THE MIDI MAPPING SWITCHES
          if gkOnOff=0&&iMIDIflag=0 then            ; SENSE FLTK ON/OFF SWITCH & WHETHER THIS IS A MIDI NOTE ITS STATUS WILL BE IGNORED
          turnoff                                   ; TURNOFF THIS INSTRUMENT IMMEDIATELY
          endif                                     ; ENDI OF THIS CONDITIONAL BRANCH
          if iMIDIflag=1 then                       ; IF THIS IS A MIDI ACTIVATED NOTE...
iPitchRatio =         icps/cpsoct(8)                ; MAP TO MIDI NOTE VALUE TO PITCH (CONVERT TO RATIO: MIDDLE C IS POINT OF UNISON)
          else                                      ; OTHERWISE...
iPitchRatio =         1                             ; PITCH RATIO IS JUST 1
          endif                                     ; END OF THIS CONDITIONAL BRANCH
iporttime =         0.05                            ; PORTAMENTO TIME
gkporttime linseg    0, .01, iporttime, 1, iporttime ; gkporttime WILL RAMP UP AND HOLD THE VALUE iporttime
kGPS      portk     gkGPS, gkporttime               ; APPLY PORTAMENTO TO GRAINS-PER-SECOND VARIABLE
ktrigger  metro     gkGPS                           ; CREATE A METRICAL TRIGGER (MOMENTARY 1s) USING GRAINS-PER-SECOND AS A FREQUENCY CONTROL
kptr      portk     gkptr, gkporttime               ; APPLY PORTAMENTO TO POINTER VARIABLE
kLFO      lfo       (gkLFOamp * 0.5), gkLFOfrq, 1   ; TRIANGLE WAVEFORM LFO TO CREATE AN LFO POINTER
kptr      =         kptr + (kLFO + 0.5)             ; ADD POINTER VARIABLE TO POINTER LFO
kptr      wrap      kptr, 0, 1                      ; WRAP OUT OF RANGE VALUE FOR POINTER BETWEEN ZERO AND 1
giSampleLen =         (nsamp(gifn))/sr              ; DERIVE SAMPLE LENGTH IN SECONDS
kptr      =         kptr * giSampleLen              ; RESCALE POINTER ACCORDING TO SAMPLE LENGTH
; OPCODE   KTRIGGER, KMINTIME, KMAXNUM, KINSNUM, KWHEN, KDUR,  P4     P5
          schedkwhen ktrigger, 0, 0, 2, 0, 0, kptr, iPitchRatio ; TRIGGER INSTR 2 ACCORDING TO TRIGGER. SEND POINTER VALUE VIA P-FIELD 4, SEND MIDI PITCH RATIO VIA P5
          endin

          instr     2                               ; SCHEDKWHEN TRIGGERED INSTRUMENT. ON FOR JUST AN INSTANCE. THIS INSTRUMENT DEFINES GRAIN DURATION, ADDS GRAIN GAP OFFSET, AND TRIGGERS THE GRAIN SOUNDING INSTRUMENT
idur      random    i(gkdurMin), i(gkdurMax)        ; DERIVE A GRAIN DURATION ACCORDING TO DURATION RANGE SETTINGS
igap_OS   random    0, i(gkgap_OS)                  ; DERIVE A GRAIN GAP OFFSET ACCORDING TO FLTK VARIABLE "Grain Gap Offset"
          event_i   "i", 3, igap_OS, idur, p4, p5   ; TRIGGER INSTRUMENT 3 (GRAIN SOUNDING INSTRUMENT). PASS POINTER VALUE VIA P-FIELD 4. GRAIN GAP OFFSET IS IMPLEMENTED USING P2/'WHEN' PARAMETER FIELD. SEND MIDI PITCH RATIO VIA P5
          endin

          instr     3                               ; GRAIN SOUNDING INSTRUMENT
iwidth    =         i(gkwidth)                      ; DERIVE AN I-RATE VERSION OF gkwidth
iampdepth =         i(gkampdepth)                   ; DERIVE AN I-RATE VERSION OF gkampdepth
iptr_OS   =         i(gkptr_OS)                     ; DERIVE AN I-RATE VERSION OF gkptr_OS (POINTER OFFSET)
ioct_OS   random    -i(gkpchosrange), i(gkpchosrange) ; DERIVE CONTINUOUS TRANSPOSITION CONSTANT
irndoctave random    i(gkrndoctavemin), i(gkrndoctavemax) ; DERIVE OCTAVE INTERVAL TRANSPOSITION CONSTANT
ipchrto   =         cpsoct(8+int(irndoctave)+i(gkoct)+ioct_OS)/cpsoct(8) ; CREATE A PITCH RATIO (TO UNISON) CONSTANT COMBINING ALL TRANSPOSITION CONSTANTS
ipchrto   =         ipchrto * p5                    ; SCALE PITCH RATIO WITH P5 WHICH, TRACED BACK THROUGH INSTR 2 TO INSTR 1, IS MIDI PITCH RATIO
iskip     =         p4 + rnd(iptr_OS)               ; DEFINE 'IN-SKIP' INTO THE SOUND FILE (IN SECONDS) FROM POINTER VALUE PASSED FROM CALLER INSTRUMENT AND RANDOM POINTER OFFSET
iatt      =         i(gkatt)                        ; DERIVE AN I-RATE VERSION OF gkatt (ATTACK TIME)
idec      =         i(gkdec)                        ; DERIVE AN I-RATE VERSION OF gkdec (DECAY TIME)
          if iatt+idec>1 then                       ; IF ATTACK TIME AND DECAY TIME ARE GREATER THAN 1 THEN THE VALUES SHOULD BE RESCALED SO THAT THE SUM IS EQUAL TO 1
iatt      =         iatt/(iatt+idec)                ; RESCALE iatt
idec      =         idec/(iatt+idec)                ; RESCALE idec
          endif                                     ; END OF CONDITIONAL BRANCHING
aenvL     linseg    0, (iatt * p3), 1, ((1 - iatt - idec) * p3), 1, (idec * p3), 0 ; DEFINE GRAIN AMPLITUDE ENVELOPE (STRAIGHT SEGMENTS)
aenvE     expsega   .0001, (iatt * p3), 1, ((1 - iatt - idec) * p3), 1, (idec * p3), .0001 ; DEFINE GRAIN AMPLITUDE ENVELOPE (EXPONENTIAL SEGMENTS)
aenv      ntrpol    aenvL, aenvE, gkEnvType         ; CREATE A RESULTANT ENVELOPE THAT IS A CONTINUOUS MORPH BETWEEN THE STRAIGHT AND EXPONENTIAL VERSIONS ABOVE
iamp      =         (1 - rnd(iampdepth))*i(gkgain)  ; DERIVE AMPLITUDE FROM 'Gain' SLIDER AND FROM 'Random Amplitude Depth' SLIDER
ipan      random    -iwidth, iwidth                 ; DERIVE A PANNING POSITION FOR THIS GRAIN FROM 'Random Panning Amount' SLIDER
ipan      =         ipan + .5                       ; OFFSET ipan by +0.5
aptr      line      iskip, p3 / ipchrto, iskip+p3   ; DEFINE A MOVING POINTER FUNCTION TO READ GRAIN FROM FUNCTION TABLE CONTAINING SOURCE AUDIO
asig      tablei    aptr * sr, gifn                 ; READ AUDIO FROM SOURCE SOUND FUNCTION TABLE. I.E. CREATE GRAIN
; GRAIN-BY-GRAIN RING MODULATION
          if gkRMOnOff=1 then                       ; IF BAND-PASS FILTERING ON/OFF SWITCH IS ON...
iRMfreq   random    i(gkRMfreqmin), i(gkRMfreqmax)  ; DEFINE RANDOM RING MODULATION FREQUENCY
anoRM     =         1                               ; A-RATE CONSTANT VALUE OF '1'
amod      oscil     1, iRMfreq, 11                  ; CREATE RING MODULATING OSCILATOR
amod      ntrpol    anoRM, amod, gkRMmix            ; CREATE A MIX BETWEEN RING MODULATING OSCILATOR AND CONSTANT VALUE '1'
asig      =         asig * amod                     ; RING MODULATE AUDIO SIGNAL
          endif                                     ; END OF CONDITIONAL BRANCHING
; GRAIN-BY-GRAIN BAND-PASS FILTERING
          if gkBPFOnOff=1 then                      ; IF BAND-PASS FILTERING ON/OFF SWITCH IS ON...
iBPFcut   random    i(gkBPFcutmin), i(gkBPFcutmax)  ; DEFINE RANDOM FILTER CUTOFF VALUE (IN OCT FORMAT)
iBPFfrq   =         cpsoct(iBPFcut)                 ; CONVERT TO CPS FORMAT
iBPFbw    random    i(gkBPFbwmin), i(gkBPFbwmax)    ; DEFINE RANDOM BANDWIDTH VALUE
aBPF      reson     asig, iBPFfrq, iBPFbw*iBPFfrq, 1 ; FILTER AUDIO USING reson OPCODE
asig      ntrpol    asig, aBPF*i(gkBPFgain), gkBPFmix ; CREATE MIX BETWEEN THE FILTERED SOUND AND THE DRY SOUND
          endif                                     ; END OF CONDITIONAL BRANCHING
asig      =         asig * aenv * iamp              ; APPLY AMPLITUDE CONSTANT AND GRAIN ENVELOPE
gasendL   =         gasendL + (asig * ipan)         ; APPLY PANNING VARIABLE AND CREATE LEFT CHANNEL ACCUMULATED OUTPUT
gasendR   =         gasendR + (asig * (1 - ipan))   ; APPLY PANNING VARIABLE AND CREATE RIGHT CHANNEL ACCUMULATED OUTPUT
          endin

          instr     4                               ; GLOBAL PROCESSING OF GRANULAR OUTPUT & REVERB INSTRUMENT
asigL     =         gasendL                         ; READ ACCUMULATED AUDIO SENT BY GRAIN RENDERING INSTRUMENT AND CREATE A LOCAL AUDIO VARIABLE OUTPUT (THIS IS TO ALLOW REDEFINITION OF THE VARIABLE WITHIN THE SAME LINE OF CODE - NOT POSSIBLE WITH GLOBAL VARIABLES)
asigR     =         gasendR                         ; READ ACCUMULATED AUDIO SENT BY GRAIN RENDERING INSTRUMENT AND CREATE A LOCAL AUDIO VARIABLE OUTPUT (THIS IS TO ALLOW REDEFINITION OF THE VARIABLE WITHIN THE SAME LINE OF CODE - NOT POSSIBLE WITH GLOBAL VARIABLES)
          if gkFiltOnOff=1 then                     ; IF GLOBAL FILTERING ON/OFF SWITCH IS ON...
kHPFcf    portk     gkHPFcf, gkporttime             ; APPLY PORTAMENTO TO HIGH-PASS FILTER CUTOFF VARIABLE
kLPFcf    portk     gkLPFcf, gkporttime             ; APPLY PORTAMENTO TO LOW-PASS FILTER CUTOFF VARIABLE
asigL     buthp     asigL, kHPFcf                   ; APPLY HIGH-PASS FILTER TO LEFT CHANNEL AUDIO...
asigL     buthp     asigL, kHPFcf                   ; ...AND AGAIN TO SHARPEN CUTOFF SLOPE
asigR     buthp     asigR, kHPFcf                   ; APPLY HIGH-PASS FILTER TO LEFT CHANNEL AUDIO...
asigR     buthp     asigR, kHPFcf                   ; ...AND AGAIN TO SHARPEN CUTOFF SLOPE
asigL     butlp     asigL, kLPFcf                   ; APPLY LOW-PASS FILTER TO LEFT CHANNEL AUDIO...
asigL     butlp     asigL, kLPFcf                   ; ...AND AGAIN TO SHARPEN CUTOFF SLOPE
asigR     butlp     asigR, kLPFcf                   ; APPLY LOW-PASS FILTER TO RIGHT CHANNEL AUDIO...
asigR     butlp     asigR, kLPFcf                   ; ...AND AGAIN TO SHARPEN CUTOFF SLOPE
          endif                                     ; END OF CONDITIONAL BRANCHING
aSigL     =         asigL * (1 - gkRvbDryWet)       ; SCALE AUDIO SIGNAL WITH FLTK AMPLITUDE SLIDER AND GRAIN CLOUD ENVELOPE
aSigR     =         asigR * (1 - gkRvbDryWet)       ; SCALE AUDIO SIGNAL WITH FLTK AMPLITUDE SLIDER AND GRAIN CLOUD ENVELOPE
          outs      aSigL, aSigR                    ; SEND AUDIO TO OUTPUTS
          if gkRvbOnOff=1 then                      ; IF REVERB ON/OFF SWITCH IS ON...
          denorm    asigL, asigR                    ; ...DENORMALIZE BOTH CHANNELS OF AUDIO SIGNAL
arvbL, arvbR reverbsc  asigL  * gkRvbDryWet, asigR  * gkRvbDryWet, gkfblvl, gkfco ; CREATE REVERBERATED SIGNAL (USING UDO DEFINED ABOVE)
          outs      arvbL, arvbR                    ; SEND REVERBERATED SIGNAL TO AUDIO OUTPUTS
          endif                                     ; END OF CONDITIONAL BRANCHING
          clear     gasendL, gasendR                ; ZERO GLOBAL AUDIO VARIABLES USED TO SEND ACCUMULATED GRAINS
          endin

          instr     99                              ; RECORDING INSTRUMENT
          if gkrecord=1 then                        ; IF 'Record' switch is on...
aL, aR    monitor
; OPCODE FILENAME                          | FORMAT | OUT1  | OUT2 etc...
          endif
          endin
</CsInstruments>
<CsScore>
f 1 0 1048576 1 "ClassicalGuitar.wav" 0 4 1  ; THE SOUND FILE
f 11 0 512 10 1  ; SINE WAVE
i 4 0 36  ; GLOBAL PROCESSING OF GRANULAR OUTPUT & REVERB
; a MIDI keyboard can play instrument 1: p4 = MIDI key, p5 = velocity
i 1 0 14 0 0
</CsScore>
</CsoundSynthesizer>
