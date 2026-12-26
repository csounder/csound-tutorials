<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-leslie.csd: Leslie Speaker
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Author: Iain McCurdy (2016)

          opcode    DopplerSpin, aa, akkkkki
asig, kfreq, kAmpDepth, kAmpPhase, kPanDepth, kDopDep, ishape xin

isine     ftgen     0, 0, 1024, 10, 1
aAmp      osciliktp kfreq, ishape, kAmpPhase           ; AN LFO DEFINES A VARIABLE USED TO MODULATE AMPLITUDE (NOTE: VARIABLE PHASE). THIS MODELS THE LOCATION WITHIN THE CIRCLE FROM WHICH WE ARE LISTENING. NO AMPLITUDE MODULATION REPRESENT REPRESENTS OUR LISTENING POSITION BEING EXACTLY CENTRAL, MAXIMUM MODULATION REPRESENTS US BEING NEAR TO THE EDGE OF A LARGE CIRCLE. THE CONTROL OVER PHASE OF THIS LFO REPRESENTS WHICH EDGE WE ARE CLOSER TO.
aAmp      =         (aAmp * 0.5 * kAmpDepth) + 0.5     ; RESCALE AND OFFSET AMPLITUDE MODULATION LFO

aPan      oscili    (kPanDepth * 0.5), kfreq, ishape, 0.75 ; AN LFO DEFINES A VARIABLE FOR PANNING CONTROL - I.E. WHETHER SOUND IS CURRENTLY TO OUT LEFT OR TO OUT RIGHT. NOTE THAT PHASE IS 0.75 AND THEREFORE 0.75 RADIANS (OR 270 DEGREES OUT OF PHASE) WITH THE DELAY MODULATION
aPan      =         aPan + 0.5                         ; OFFSET PANNING LFO

iMaxDelay =         4                                  ; DEFINE A VARIABLE THAT WILL BE USE FOR 'MAXIMUM DELAY TIME' (BUFFER LENGTH)
aDelTim   oscili    kDopDep, kfreq, ishape, 0          ; AN LFO DEFINES A VARIABLE FOR DELAY TIME (NOTE PHASE AT ZERO)
aDelTim   =         aDelTim + kDopDep                  ; DELAY TIME VARIABLE 'aDelay' IS OFFSET TO STAY WITHIN THE POSITIVE DOMAIN

; vdelayxw IS USED FOR THE DELAY READ/WRITE AS IT MODULATES THE WRITE POINTER RATHER THAN THE READ POINTER.
; THIS IS MORE APPROPRIATE IN THIS EXAMPLE AS THE SOURCE IS MOVING BUT THE POINT OF LISTENING IS STATIONARY
aDelTap   vdelay    asig*aAmp, aDelTim, iMaxDelay      ; , 16

aL, aR    pan2      aDelTap, aPan, 1                   ; APPLY PANNING TO SIGNAL OUTPUT FROM DELAY USING pan2 OPCODE. CREATE A NEW

          xout      aL, aR
          endop

gisine    ftgen     0, 0, 4096, 10, 1                  ; sine wave
gitri     ftgen     0, 0, 1024, -7, 0, 512, 1, 512, 0  ; triangle wave

giSrc     ftgen     0, 0, 4096, 10, 1, 0.5, 0.4, 0.01, 0.01, 0.01, 0.01, 0, 0.01 ; waveform of a single tonewheel (not quite a sine wave)
; giAllOut ftgen 0,0,4096,31, giSrc, 1,1,0, 2,1,0, 3,1,0, 4,1,0, 8,1,0 ; composite of several tonewheels
giAllOut  ftgen     0, 0, 4096, 9, 1, 1, 0, 2, 1, 0, 3, 1, 0, 4, 1, 0, 5, .1, 0, 6, .1, 0, 7, .1, 0, 8, 1, 0 ; composite of several tonewheels

          instr     1                                  ; a basic MIDI triggered organ sound
aEnv      linsegr   0, 0.005, 1, 0.01, 0               ; anti-click envelope
aMix      poscil    0.5*aEnv, cpsmidinn(p4), giAllOut  ; basic organ sound
          chnmix    aMix, "send"                       ; mix into send 'channel'
          endin

          instr     99                                 ; a Leslie speaker effect
kSpeed    init      0                                  ; Fast
; 0=slow 1=fast
aMix      chnget    "send"                             ; read in organ sound from instr 1

aL        diskin2   "fox.wav", 1, 0, 1                 ; the live input
aR        =         aL
aMix      +=        aL+aR                              ; mix both live audio in channels into the organ sound

kCF_High  init      800                                ; Tweeter: Cutoff, 20 to 8000
kCF_Low   init      800                                ; Woofer: Cutoff, 20 to 8000

kHF_Slow  init      48                                 ; Tweeter: RPM slow, 5 to 1000
kHF_Fast  init      400                                ; Tweeter: RPM fast, 5 to 1000

kLF_Slow  init      40                                 ; Woofer: RPM slow, 5 to 1000
kLF_Fast  init      342                                ; Woofer: RPM fast, 5 to 1000

kHF_Damp  init      0.5                                ; Tweeter: Damping, 0.01 to 8
kLF_Damp  init      1.5                                ; Woofer: Damping, 0.01 to 8

kHF_Trem  chnget    "HF_Trem"                          ; tremolo modulation depth
kLF_Trem  chnget    "LF_Trem"

kHF_Dop   init      0.2                                ; Tweeter: Doppler, 0 to 2
kLF_Dop   init      0.1                                ; Woofer: Doppler, 0 to 2

kHF_Pan   init      0.4                                ; Tweeter: High frequency pan, 0 to 1
kLF_Pan   init      0.4                                ; Tweeter: High frequency pan 2, 0 to 1

kHF_Amp   init      0.3                                ; Tweeter: Amplitude, 0 to 1
kLF_Amp   init      0.3                                ; Woofer: Amplitude, 0 to 1

aLF       butlp     aMix, kCF_Low                      ; woofer audio signal
aHF       buthp     aMix, kCF_High                     ; tweeter audio signal

          if kSpeed==0 then                            ; if speed is slow
kLF_Speed =         kLF_Slow                           ; set woofer speed to slow speed as defined in the set-up pop-up
kHF_Speed =         kHF_Slow                           ; set tweeter speed to slow speed as defined in the set-up pop-up
          else
kLF_Speed =         kLF_Fast                           ; set woofer speed to slow speed as defined in the set-up pop-up
kHF_Speed =         kHF_Fast                           ; set tweeter speed to slow speed as defined in the set-up pop-up
          endif

kportramp linseg    0, 0.01, 1                         ; portamento time ramps up quickly from zero
kLF_Speed portk     kLF_Speed, kLF_Damp                ; damp speed change from
kHF_Speed portk     kHF_Speed, kHF_Damp

aHF_L, aHF_R DopplerSpin aHF, kHF_Speed, kHF_Amp, 0.5, kHF_Pan, kHF_Dop, gisine ; call UDO
aLF_L, aLF_R DopplerSpin aLF, kLF_Speed, kLF_Amp, 0.5, kLF_Pan, kLF_Dop, gisine

          outs      aHF_L, aHF_R
          outs      aLF_L, aLF_R

; GRAPHICAL ROTATING SPEAKERS
kPhsTweeter poscil    1, kHF_Speed, gitri
kPhsWoofer poscil    1, kLF_Speed, gitri
ktrig     metro     16
          if ktrig==1 then
Smsg      sprintfk  "bounds(%d, 10, %d, 16)", 122+(8*(1-kPhsTweeter)), kPhsTweeter*16
          chnset    Smsg, "TweeterID"
Smsg      sprintfk  "bounds(%d, 33, %d, 40)", 110+(20*(1-kPhsWoofer)), kPhsWoofer*40
          chnset    Smsg, "WooferID"
          endif

          chnclear  "send"                             ; clear audio send channel (organ)
          endin

          instr     1000                               ; launches plant popups
klaunch   init      0

kpressed  chnget    "setup_Button"
          if changed(kpressed)==1 then
Smsg      sprintfk  "show(%d), pos(1, 19)", klaunch
          chnset    Smsg, "setupPlant"
          endif
klaunch   =         1
          endin
</CsInstruments>
<CsScore>
i 99   0 40
i 1000 0 40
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
