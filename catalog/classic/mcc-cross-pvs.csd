<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-cross-pvs.csd: One Sound Speaks Through Another
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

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
gkamp1    init      0.256                                       ; Source amplitude, 0 to 1
gkamp2    init      0.25                                        ; Destination amplitude, 0 to 1

gkoct     init      0                                           ; Source transpose: Octaves, -2 to 2
gksemi    init      0                                           ; Source transpose: Semitones, -12 to 12
gkinput   init      1                                           ; Destination input, 0 to 1: Live Input | Drum Loop
          endif
          endin

          instr     1
kmlt      =         cpsoct(8+gkoct+(gksemi/12))/cpsoct(8)       ; DERIVE A PLAYBACK SPEED RATIO FROM TRANSPOSE SETTING

Sfile1    =         "SynthPad.wav"                              ; _Browse1
asrcL, asrcR FilePlay2 Sfile1, kmlt, 0, 1                       ; READ A STORED AUDIO FILE FROM THE HARD DRIVE

          if gkinput=0 then                                     ; IF 'INPUT' SELECTOR IS ON 'Live Input'
adest     diskin2   "fox.wav", 1, 0, 1                          ; the live input
          elseif gkinput=1 then                                 ; IF 'INPUT' SELECTOR IS ON 'Drum Loop'
Sfile2    =         "loop.wav"                                  ; _Browse2
adest, asigR FilePlay2 Sfile2, 1, 0, 1                          ; READ A STORED AUDIO FILE FROM THE HARD DRIVE
          endif                                                 ; END OF CONDITIONAL BRANCHING

iFFTsize  =         1024                                        ; SET FFT SIZE TO BE USED IN ANALYSIS
ioverlap  =         256                                         ; SET OVERLAP SIZE TO BE USED IN ANALYSIS
iwinsize  =         1024                                        ; SET WINDOW SIZE TO BE USED IN ANALYSIS
iwintype  =         1                                           ; SET WINDOW TYPE TO BE USED IN ANALYSIS
fsrcL     pvsanal   asrcL, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
fsrcR     pvsanal   asrcR, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.
fdest     pvsanal   adest, iFFTsize, ioverlap, iwinsize, iwintype ; ANALYSE THE AUDIO SIGNAL. OUTPUT AN F-SIGNAL.

fcrossL   pvscross  fsrcL, fdest, gkamp1, gkamp2                ; IMPLEMENT fsig CROSS SYNTHESIS
fcrossR   pvscross  fsrcR, fdest, gkamp1, gkamp2                ; IMPLEMENT fsig CROSS SYNTHESIS

; OUTPUT OPCODE INPUT
aresynL   pvsynth   fcrossL                                     ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL (LEFT CHANNEL)
aresynR   pvsynth   fcrossR                                     ; RESYNTHESIZE THE f-SIGNAL AS AN AUDIO SIGNAL (RIGHT CHANNEL)
          outs      aresynL*2.9, aresynR*2.9                    ; SEND THE RESYNTHESIZED SIGNAL TO THE AUDIO OUTPUTS
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 10 0 36  ; GUI
i 1  0 12
</CsScore>
</CsoundSynthesizer>
