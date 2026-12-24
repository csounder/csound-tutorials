<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-live-sndwarp.csd: Sndwarp on a Live Input
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; FLTK INTERFACE CODE
; LABEL          | WIDTH | HEIGHT | X | Y

; BORDERS     TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; COUNTERS       MIN | MAX | STEP1 | STEP2 | TYPE | WIDTH | HEIGHT | X  | Y  | OPCODE
gkolap    init      10                                      ; Number of Overlaps, 1 to 200
gkwfn     init      1                                       ; Grain Envelope:, 1 to 6
gkmonostereo init      1                                    ; mono, 1 to 3

; SWITCHES                           ON | OFF | TYPE | WIDTH | HEIGHT | X | Y | OPCODE
gkbalance init      0                                       ; Balance
gkclip    init      1                                       ; clip
gkpch2uni init      0                                       ; to unison
gkfreeze  init      0                                       ; freeze
; set button 'on' colours to yellow

; NUMBER DISPLAY BOXES  WIDTH | HEIGHT | X | Y

; SLIDERS                  MIN |  MAX  | EXP | TYPE |   DISP   | WIDTH | HEIGHT | X   | Y
gkInGain  init      0.5                                     ; Input Gain, 0 to 1
gkamp     init      0.7                                     ; Output Gain, 0 to 1
gkmix     init      1                                       ; Dry/Wet Mix, 0 to 1
gkwsize   init      7000                                    ; Window (Grain) Size in samples (i-rate), 1 to sr*2
gkrnd     init      1000                                    ; Window (Grain) Size Randomization Factor (i-rate), 0 to 10000
gkpch     init      1                                       ; Pitch Ratio, 0.01 to 8
gkdly     init      0                                       ; Range (seconds), 0 to 5
gkbeta    init      1                                       ; Distribution Shape (Uniform - Linear - Exponential), 1 to 16
gkfback   init      0                                       ; Feedback (caution!), 0 to 1
gkManPtrPort init      0.5                                  ; Portamento, 0 to 1
gkManPtr  init      0                                       ; Manual Pointer Offset, -1 to 0

; INITIALISATION OF SLIDERS AND COUNTERS

; INSTRUCTIONS AND INFO PANEL

; TEXT BOXES            TYPE | FONT | SIZE | WIDTH | HEIGHT | X | Y

; END OF FLTK INTERFACE CODE
gibuffer  ftgen     0, 0, 1048576, 2, 0                     ; Buffer table. Roughly 23 seconds duration.
gibufferR ftgen     0, 0, 1048576, 2, 0                     ; right channel
; GRAIN ENVELOPE WINDOW FUNCTION TABLES:
giwfn1    ftgen     0, 0, 131072, 9, .5, 1, 0               ; HALF SINE
giwfn2    ftgen     0, 0, 131072, 7, 0, 3072, 1, 128000, 0  ; PERCUSSIVE - STRAIGHT SEGMENTS
giwfn3    ftgen     0, 0, 131072, 5, .001, 3072, 1, 128000, 0.001 ; PERCUSSIVE - EXPONENTIAL SEGMENTS
giwfn4    ftgen     0, 0, 131072, 7, 0, 1536, 1, 128000, 1, 1536, 0 ; GATE - WITH ANTI-CLICK RAMP UP AND RAMP DOWN SEGMENTS
giwfn5    ftgen     0, 0, 131072, 7, 0, 128000, 1, 3072, 0  ; REVERSE PERCUSSIVE - STRAIGHT SEGMENTS
giwfn6    ftgen     0, 0, 131072, 5, .001, 128000, 1, 3072, 0.001 ; REVERSE PERCUSSIVE - EXPONENTIAL SEGMENTS
          instr     1
ain       diskin2   "fox.wav", 1, 0, 1                      ; the live input
ain       =         ain*gkInGain
          outch     1, ain*(1-gkmix)
aFBackSig, aFBackSigR init      0                           ; audio feedback signal (initialised for first performance iteration)
aFBackSig dcblock2  aFBackSig                               ; filter dc offset from feedback signal
          if gkclip==1 then                                 ; if clip switch is on...
aFBackSig clip      aFBackSig, 0, 0dbfs                     ; clip feedback signal at maximum amplitude using bram de jong method
          if gkmonostereo==3 then                           ; and if stereo in/out mode is also chosen
aFBackSigR clip      aFBackSigR, 0, 0dbfs                   ; clip right channel feedback signal
          endif
          endif
aphsW     phasor    (sr*(1-gkfreeze))/ftlen(gibuffer)       ; pointer 0 - 1 ;create a moving phase value that will be used to point to locations in a function table where input audio signal will be written

          if gkfreeze==0 then
          tablew    ain+aFBackSig, aphsW, gibuffer, 1       ; write input audio to table
          endif

          if gkmonostereo==3 then                           ; if stereo in/out mode has been chosen...
aR        diskin2   "fox.wav", 1, 0, 1                      ; the live input
aR        =         aR*gkInGain                             ; rescale its amplitude with 'Input Gain' slider
          if gkfreeze==0 then
          tablew    aR+aFBackSigR, aphsW, gibufferR, 1      ; write right channel audio input audio to table
          endif
          outch     2, aR*(1-gkmix)
          else
          outch     2, ain*(1-gkmix)
          endif
kporttime linseg    0, 0.001, 0.03                          ; portamento time. Rises quickly from zero to a held value.
kpch      portk     gkpch, kporttime                        ; Apply portamento smoothing to changes made to the pitch multiplier
apch      interp    kpch                                    ; interpolate pitch multiplier variable to create an a-rate version. This will produce higher quality results when pitch is modulated.
kManPtr   portk     gkManPtr, kporttime*10*gkfreeze*gkManPtrPort
ktrig     changed   gkwsize, gkrnd, gkolap, gkwfn           ; if any of the list of input args. change, generate a trigger impulse (momentary '1'). The input args are all i-rate in sndwarp so reinitialisation will be required for their changes to register.
          if ktrig==1 then                                  ; if a trigger hass been generated...
          reinit    UPDATE_SNDWARP                          ; ... begin a reinitialisation pass from the given label
          endif
UPDATE_SNDWARP:                                             ; a label. Reinitialisation begins from here.
imode     =         1                                       ; sndwarp mode. (1=pointer mode, timestretch mode not so useful in a live audio in application)
ibeg      =         0                                       ; point in the function table from which to begin reading audio (0=beginning)
iwsize    =         i(gkwsize)                              ; window (grain) size in samples
irnd      =         i(gkrnd)                                ; window (grain) size randomisation bandwidth in samples
iolap     =         i(gkolap)                               ; number of grain overlaps
kRndDly   betarand  gkdly, 1, gkbeta                        ; random grain delay time
iMaxDur   =         (iwsize+irnd)/sr                        ; maximum grain duration in seconds
kTransComp limit     iMaxDur*(gkpch-1), 0, ftlen(gibuffer)/sr
kdelay    =         (kTransComp+kRndDly) / (ftlen(gibuffer)/sr) ; delay time required when reading grains from the function table
          if gkfreeze==1 then
kdelay    =         kdelay + (sr/(ftlen(gibuffer))*1.75*iwsize/sr) ; if freeze mode is active regress the read pointer a small amount
          endif
aphsR     wrap      aphsW-kdelay+kManPtr, 0, 1              ; location from which to read grain. This is always directly related to the poistion of the write pointer.
iwfn      =         giwfn1+i(gkwfn)-1                       ; Grain amplitude windowing shape
asig, ac  sndwarp   1, aphsR*(ftlen(gibuffer)/sr), apch, gibuffer, ibeg, iwsize, irnd, iolap, iwfn, imode
          if gkbalance==1 then                              ; if 'balance switch is on...
asig      balance   asig, ac                                ; ... amplitude balance the signal
          endif
          if gkmonostereo==1 then                           ; if 'mono' mode seleced...
aFBackSig =         asig*gkfback                            ; create feedback signal for next iteration. (This will be written into the function table along with the live audio in.)
aR        =         asig
          elseif gkmonostereo==2 then                       ; or if 'stereo out' mode
aR, acR   sndwarp   1, aphsR*(ftlen(gibuffer)/sr), apch, gibuffer, ibeg, iwsize, irnd, iolap, iwfn, imode
          if gkbalance==1 then
aR        balance   aR, acR
          endif
aFBackSig =         (asig+aR)*gkfback                       ; create feedback signal, a mixture of the left and right sndwarp output channels
          else                                              ; otherwise 'stereo in/out' mode
aR, acR   sndwarp   1, aphsR*(ftlen(gibufferR)/sr), apch, gibufferR, ibeg, iwsize, irnd, iolap, iwfn, imode
          if gkbalance==1 then
aR        balance   aR, acR
          endif
aFBackSig =         asig*gkfback                            ; left channel feedback signal
aFBackSigR =         aR*gkfback                             ; right channel feedback signal
          endif
          rireturn                                          ; return from reinitialisation
          outs      (asig*gkamp*gkmix)*.34, (aR*gkamp*gkmix)*.34 ; send audio to outputs
          endin

          instr     99                                      ; Update GUI labels
iwfn      =         i(gkwfn)                                ; window shape choice
          if iwfn==1 then
Slabel    =         "Half Sine"
          elseif iwfn==2 then
Slabel    =         "Percussive (linear segments)"
          elseif iwfn==3 then
Slabel    =         "Percussive (exponential segments)"
          elseif iwfn==4 then
Slabel    =         "Gate"
          elseif iwfn==5 then
Slabel    =         "Reverse Percussive (linear segments)"
          elseif iwfn==6 then
Slabel    =         "Reverse Percussive (exponential segments)"
          endif

imonostereo init      i(gkmonostereo)                       ; mono/stereo mode choice
          if imonostereo==1 then
Slabel2   =         "mono"
          elseif imonostereo==2 then
Slabel2   =         "stereo out"
          else
Slabel2   =         "stereo in/out"
          endif

          endin

          instr     100
          endin

          instr     101                                     ; reset manual pointer when freeze is unfrozen
ktrigger  trigger   gkfreeze, 0.5, 1
          endin
</CsInstruments>
<CsScore>
i 1   0 36  ; live sndwarp instrument
i 101 0 36
e
</CsScore>
</CsoundSynthesizer>
