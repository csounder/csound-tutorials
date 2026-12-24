<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; hrt-fewer-bits.csd: Bit Depth as a Slider
; Iain McCurdy. From The Csound Catalog: Dr.B's Models: Triggers, Toggles and Tools. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          opcode    FilePlay2, aa, Skoo      ; Credit to Joachim Heintz
; gives stereo output regardless your soundfile is mono or stereo
Sfil, kspeed, iskip, iloop xin
ichn      filenchnls Sfil
          if ichn == 1 then
aL        diskin2   Sfil, kspeed, iskip, iloop
aL        =         aL*32768
aR        =         aL
          else
aL, aR    diskin2   Sfil, kspeed, iskip, iloop
aL        =         aL*32768
aR        =         aR*32768
          endif
          xout      aL, aR
          endop

          instr     1                        ; GUI
ktrig     metro     10
          if (ktrig == 1) then
gkinput   init      1                        ; Input
gkbitdepth init      1.84                    ; Bit_Depth, 1 to 16

Sdisp     sprintfk  "%02d", gkbitdepth

gkgain    init      0.392                    ; Output_Gain
          endif
          endin

          instr     2
          if gkinput=0 then                  ; CHECK STATUS OF gkinput
Sfile1    =         "AndItsAll.wav"          ; _Browse1
asig, asigR FilePlay2 Sfile1, 1, 0, 1        ; READ IN SOUND FILE FROM DISK
          elseif gkinput=1 then              ; CHECK STATUS OF gkinput
Sfile2    =         "808loopMono.wav"        ; _Browse2
asig, asigR FilePlay2 Sfile2, 1, 0, 1        ; READ IN SOUND FILE FROM DISK
          elseif gkinput=2 then              ; CHECK STATUS OF gkinput
asig      diskin2   "fox.wav", 1, 0, 1       ; the live input
asig      =         asig*32768
          endif                              ; END OF if... BRANCHING

kvalues   pow       2, gkbitdepth            ; RAISES 2 TO THE POWER OF kbitdepth. THE OUTPUT VALUE REPRESENTS THE NUMBER OF POSSIBLE VALUES AT THAT PARTICULAR BIT DEPTH
k16bit    pow       2, 16                    ; RAISES 2 TO THE POWER OF 16
ksig      downsamp  asig                     ; CREATE A K-RATE VERSION OF asig
ksig      =         int(ksig * (kvalues/k16bit)) ; QUANTISE ksig-
ksig      =         ksig * (k16bit/kvalues)  ; -AND RESCALE IT TO MATCH THE ORIGINAL AMPLITUDE
asig      interp    ksig                     ; CREATE AN AUDIO-RATE VERSION OF THE QUANTISED SIGNAL
          outs      (asig*gkgain)/8402, (asig*gkgain)/8402
          endin
</CsInstruments>
<CsScore>
; INSTR | START | DURATION
i 1 0 36  ; GUI
i 2 0 12
</CsScore>
</CsoundSynthesizer>
