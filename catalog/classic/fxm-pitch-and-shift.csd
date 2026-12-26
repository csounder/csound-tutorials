<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-pitch-and-shift.csd: Shift or Scale
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giFFTattributes0 ftgen     1, 0, 4, -2, 512, 256, 1024, 1
giFFTattributes1 ftgen     2, 0, 4, -2, 1024, 256, 1024, 1
giFFTattributes2 ftgen     3, 0, 4, -2, 2048, 128, 2048, 1
giFFTattributes3 ftgen     4, 0, 4, -2, 4096, 128, 4096, 1

; TABLE FOR EXP SLIDER
giExp8    ftgen     0, 0, 129, -25, 0, 0.125, 128, 8.0
giExp20000 ftgen     0, 0, 129, -25, 0, 1.0, 128, 20000

          opcode    FilePlay2, aa, Skoo                         ; Credit to Joachim Heintz
; gives stereo output regardless your soundfile is mono or stereo
Sfil, kspeed, iskip, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aL        diskin2   Sfil, kspeed, iskip, iloop
aR        =         aL
          else
aL, aR    diskin2   Sfil, kspeed, iskip, iloop
          endif
          xout      aL, aR
          endop

          instr     10                                          ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkshift   init      300                                         ; Frequency_Shift, -5000 to 5000
gkgain    init      2.088                                       ; Gain_Rescale, 0 to 4
klowest   init      0.406                                       ; Lowest_Frequency, 0 to 1
gklowest  tablei    klowest, giExp20000, 1

kscal     init      0.538                                       ; Frequency_Rescale, 0 to 1
gkscal    tablei    kscal, giExp8, 1

gkOutGain init      0.452                                       ; Output_Gain, 0 to 1
gkkeepform init      0                                          ; Keepform, 0 to 2: Do not preserve formants | Impose original amplitudes | Keep original spectral envelope
gkinput   init      2                                           ; Input, 0 to 2: Live Input | Voice | Drum Loop
gkFFTattributes init      0                                     ; FFTattributes, 0 to 3: 512 256 1024 1 | 1024 256 1024 1 | 2048 128 2048 1 | 4096 128 4096 1
          endif
          endin

          instr     1
          if gkinput=0 then                                     ; IF 'INPUT' SWITCH IS SET TO 'Live Input' THEN IMPLEMENT THE NEXT LINE OF CODE
asig      diskin2   "fox.wav", 1, 0, 1                          ; the live input
          elseif gkinput=1 then                                 ; IF 'INPUT' SWITCH IS SET TO 'Voice' THEN IMPLEMENT THE NEXT LINE OF CODE
Sfile1    =         "AndItsAll.wav"                             ; _Browse1
; OUTPUT  OPCODE FILE_PATH| SPEED | INSKIP | WRAPAROUND (1=ON)
asig, asigR FilePlay2 Sfile1, 1, 0, 1                           ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          else                                                  ; IF 'INPUT' SWITCH IS NOT SET TO 'STORED FILE' THEN IMPLEMENT THE NEXT LINE OF CODE
Sfile2    =         "loop.wav"                                  ; _Browse2
; OUTPUT  OPCODE FILE_PATH| SPEED | INSKIP | WRAPAROUND (1=ON)
asig, asigR FilePlay2 Sfile2, 1, 0, 1                           ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                                 ; END OF 'IF'...'THEN' BRANCHING
kSwitch   changed   gkgain, gkkeepform, gkFFTattributes         ; GENERATE A MOMENTARY '1' PULSE IN OUTPUT 'kSwitch' IF ANY OF THE SCANNED INPUT VARIABLES CHANGE. (OUTPUT 'kSwitch' IS NORMALLY ZERO)
          if kSwitch=1 then                                     ; IF I-RATE VARIABLE CHANGE TRIGGER IS '1'...
          reinit    START                                       ; BEGIN A REINITIALISATION PASS FROM LABEL 'START'
          endif
START:
iFFTsize  table     0, i(gkFFTattributes)+1
ioverlap  table     1, i(gkFFTattributes)+1
iwinsize  table     2, i(gkFFTattributes)+1
iwintype  table     3, i(gkFFTattributes)+1

fsig1     pvsanal   asig, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL THAT WAS CREATED IN INSTRUMENT 1. OUTPUT AN F-SIGNAL.
; OUTPUT  OPCODE INPUT | SHIFT_AMOUNT | LOWEST_EXPECTED_FREQUENCY | FORMANT_MODE  |   GAIN
fsig2     pvshift   fsig1, gkshift, gklowest, i(gkkeepform), i(gkgain) ; SHIFT FREQUENCIES OF THE INPUT F-SIGNAL
; OUTPUT  OPCODE INPUT | RESCALE_VALUE | FORMANT_MODE |   GAIN
fsig3     pvscale   fsig2, gkscal, i(gkkeepform), i(gkgain)     ; RESCALE THE FREQUENCY VALUES ACCORDING TO THE INPUT ARGUMENT gkscal.
; OUTPUT  OPCODE INPUT
aresyn    pvsynth   fsig3                                       ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL
          rireturn                                              ; RETURN FROM REINITIALISATION PASS TO PERFORMANCE TIME PASSES
          outs      (aresyn * gkOutGain)*.45, (aresyn * gkOutGain)*.45 ; SEND THE RESCALED, RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 30  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
