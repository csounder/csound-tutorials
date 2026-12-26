<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-prepared-piano-synth.csd: A Prepared Piano to Play
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gkinit    init      -0.01
gkMuteThresh init      0.9

giVelCurve ftgen     0, 0, 128, -16, 0, 128, 4, 1 ; VELOCITY CURVE. ADJUST CURVE VALUE ACCORDING TO THE HARDWARE KEYBOARD USED!

          instr     1      ; READ IN WIDGETS
krattle1  init      1      ; Rattle 1
kposRat1  init      0.6    ; Position ratio 1, 0 to 1
kMDRRat1  init      1000   ; MDR ratio 1, 0 to 10000
kFrqRat1  init      30     ; Frequency ratio 1, 0.1 to 10000
kLenRat1  init      0.001  ; Length ratio 1, 0.001 to 1

krubber1  init      1      ; Rubber 1
kposRub1  init      0.7    ; Position rub 1, 0 to 1
kMDRRub1  init      1000   ; MDR rub 1, 0 to 10000
kFrqRub1  init      40     ; Frequency rub 1, 0.1 to 10000
kLosRub1  init      1000   ; Los rub 1, 0 to 10000

          if changed(krattle1,kposRat1,kMDRRat1,kFrqRat1,kLenRat1,krubber1, kposRub1,kMDRRub1,kFrqRub1,kLosRub1)==1 then
          reinit    RebuildTables
          endif
RebuildTables:
girattles ftgen     1, 0, -5, -2, i(krattle1), i(kposRat1), i(kMDRRat1), i(kFrqRat1), i(kLenRat1)
girubbers ftgen     2, 0, -5, -2, i(krubber1), i(kposRub1), i(kMDRRub1), i(kFrqRub1), i(kLosRub1)
          rireturn

; PRESETS
kpreset   init      1      ; Preset

          if changed(kpreset)==1 then
; preset N.Str|Detn|Stiff|Decay|Rel|Hi.F.Loss|Uppr Lim.|Hamm.Mass|Hamm.Freq.|Str.Pos.|Str.Vel.|Scan.Frq.|Scan.Sprd.|OctShift|BC.L.1|BC.L.2|BC.L.3|BC.R.1|BC.R.2|BC.R.3|rattle|posRat|MDRRat|FrqRat|LenRat|rubber|posRub|MDRRub|FrqRub|LosRub
          if kpreset==1 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(1), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.002), "B"
          chnset    k(127), "UpperLim"
          chnset    k(1), "mass"
          chnset    k(800000), "freqH"
          chnset    k(0.09), "pos"
          chnset    k(50), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(1), "BCR2"
          chnset    k(0), "BCR3"
          chnset    k(1), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.7), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          if kpreset==2 then
          chnset    k(3), "NS"
          chnset    k(10), "D"
          chnset    k(23), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.002), "B"
          chnset    k(127), "UpperLim"
          chnset    k(1), "mass"
          chnset    k(80000), "freqH"
          chnset    k(0.06), "pos"
          chnset    k(50), "vel"
          chnset    k(0.5), "sfreq"
          chnset    k(1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(1), "BCR2"
          chnset    k(0), "BCR3"
          chnset    k(0), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(0), "rubber1"
          chnset    k(0.7), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          if kpreset==3 then
          chnset    k(2), "NS"
          chnset    k(20), "D"
          chnset    k(3), "K"
          chnset    k(3), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.6), "B"
          chnset    k(127), "UpperLim"
          chnset    k(5), "mass"
          chnset    k(5000), "freqH"
          chnset    k(0.06), "pos"
          chnset    k(50), "vel"
          chnset    k(0.05), "sfreq"
          chnset    k(1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(1), "BCR3"
          chnset    k(1), "rattle1"
          chnset    k(0.1), "posRat1"
          chnset    k(20), "MDRRat1"
          chnset    k(3000), "FrqRat1"
          chnset    k(0.6), "LenRat1"
          chnset    k(0), "rubber1"
          chnset    k(0.7), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          if kpreset==4 then
          chnset    k(2), "NS"
          chnset    k(48), "D"
          chnset    k(5), "K"
          chnset    k(1.6), "T30"
          chnset    k(0.3), "rel"
          chnset    k(0.2), "B"
          chnset    k(127), "UpperLim"
          chnset    k(10), "mass"
          chnset    k(500), "freqH"
          chnset    k(0.06), "pos"
          chnset    k(25), "vel"
          chnset    k(0), "sfreq"
          chnset    k(1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(1), "BCR3"
          chnset    k(1), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(10000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.01), "LenRat1"
          chnset    k(0), "rubber1"
          chnset    k(0.7), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          if kpreset==5 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(8), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.011), "B"
          chnset    k(127), "UpperLim"
          chnset    k(5), "mass"
          chnset    k(40000), "freqH"
          chnset    k(0.09), "pos"
          chnset    k(10), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(0), "BCL2"
          chnset    k(1), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(1), "BCR3"
          chnset    k(0), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.057), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(10000), "LosRub1"
          endif
          if kpreset==6 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(40), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.0097), "B"
          chnset    k(127), "UpperLim"
          chnset    k(10), "mass"
          chnset    k(100000), "freqH"
          chnset    k(0.09), "pos"
          chnset    k(7), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(1), "BCR2"
          chnset    k(0), "BCR3"
          chnset    k(0), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.866), "posRub1"
          chnset    k(223), "MDRRub1"
          chnset    k(107), "FrqRub1"
          chnset    k(10000), "LosRub1"
          endif
          if kpreset==7 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(8), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.005), "B"
          chnset    k(127), "UpperLim"
          chnset    k(15), "mass"
          chnset    k(1000000), "freqH"
          chnset    k(0.00), "pos"
          chnset    k(10), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(0), "BCL2"
          chnset    k(1), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(1), "BCR3"
          chnset    k(0), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.057), "posRub1"
          chnset    k(50), "MDRRub1"
          chnset    k(300), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          if kpreset==8 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(1), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.002), "B"
          chnset    k(127), "UpperLim"
          chnset    k(50), "mass"
          chnset    k(80000), "freqH"
          chnset    k(0.05), "pos"
          chnset    k(20), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(0), "BCL2"
          chnset    k(1), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(1), "BCR3"
          chnset    k(1), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(5), "MDRRat1"
          chnset    k(10), "FrqRat1"
          chnset    k(0.244), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.822), "posRub1"
          chnset    k(10), "MDRRub1"
          chnset    k(300), "FrqRub1"
          chnset    k(1440), "LosRub1"
          endif
          if kpreset==9 then
          chnset    k(3), "NS"
          chnset    k(14), "D"
          chnset    k(5), "K"
          chnset    k(8), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.016), "B"
          chnset    k(127), "UpperLim"
          chnset    k(4), "mass"
          chnset    k(80000), "freqH"
          chnset    k(0.05), "pos"
          chnset    k(20), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(1), "BCL1"
          chnset    k(0), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(1), "BCR1"
          chnset    k(0), "BCR2"
          chnset    k(0), "BCR3"
          chnset    k(0), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(1000), "MDRRat1"
          chnset    k(30), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.89), "posRub1"
          chnset    k(5), "MDRRub1"
          chnset    k(1296), "FrqRub1"
          chnset    k(1440), "LosRub1"
          endif
          if kpreset==10 then
          chnset    k(3), "NS"
          chnset    k(0), "D"
          chnset    k(35), "K"
          chnset    k(12), "T30"
          chnset    k(0.1), "rel"
          chnset    k(0.1), "B"
          chnset    k(127), "UpperLim"
          chnset    k(1), "mass"
          chnset    k(40000), "freqH"
          chnset    k(0.09), "pos"
          chnset    k(50), "vel"
          chnset    k(0), "sfreq"
          chnset    k(0.1), "sspread"
          chnset    k(0), "OctShift"
          chnset    k(0), "BCL1"
          chnset    k(1), "BCL2"
          chnset    k(0), "BCL3"
          chnset    k(0), "BCR1"
          chnset    k(1), "BCR2"
          chnset    k(0), "BCR3"
          chnset    k(1), "rattle1"
          chnset    k(0.6), "posRat1"
          chnset    k(0.5), "MDRRat1"
          chnset    k(506), "FrqRat1"
          chnset    k(0.001), "LenRat1"
          chnset    k(1), "rubber1"
          chnset    k(0.7), "posRub1"
          chnset    k(1000), "MDRRub1"
          chnset    k(40), "FrqRub1"
          chnset    k(1000), "LosRub1"
          endif
          endif

          endin

          instr     2
inum      =         p4
iOctShift =         0      ; Octave shift, -4 to 0
inum      -=        inum - (iOctShift*12)
iUpperLim =         127    ; Upper limit, 0 to 127
          if inum>iUpperLim then
          turnoff
          igoto END
          endif
iNS       =         3      ; NS, 2 to 50
iD        =         0      ; D, 0 to 20000
iK        =         1      ; K, 1 to 40
iT30      =         12     ; T30, 0.1 to 30
iB        =         0.002  ; B, 0.0001 to 1
isfreq    =         0      ; Strike frequency, 0 to 100
isspread  =         0.1    ; Strike spread, 0 to 1
irel      =         0.1    ; Release, 0.001 to 8
ifreqH    =         20000.1 ; freqH, 1 to 4e+06
imass     =         1      ; Mass, 0.0001 to 1000
ipos      =         0.09   ; Position, 0.004 to 0.996
ivel      =         50     ; Velocity, 0 to 1000
iBCL1     =         0      ; BCL1
iBCL2     =         1      ; BCL2
iBCL3     =         0      ; BCL3
iBCR1     =         0      ; BCR1
iBCR2     =         1      ; BCR2
iBCR3     =         0      ; BCR3
iBCL      =         iBCL1+(iBCL2*2)+(iBCL3*3)
iBCR      =         iBCR1+(iBCR2*2)+(iBCR3*3)

ifreq     =         cpsmidinn(p4)
ifreq     *=        octave(iOctShift)
iMIDIvel  =         1*p5/127

; OUTPUTS  OPCODE  BASE-FREQ | NUM_OF_STRINGS | DETUNING | STIFFNESS | 30 DB DECAY TIME | HIGH_FREQUENCY_LOSS | LEFT_BOUNDARY_CONDITION | RIGHT_BOUNDARY_CONDITION |  HAMMER_MASS   | HAMMER_FREQUENCY | HAMMER_INITIAL_POSITION | POSITION_ALONG_STRING | HAMMER_VELOCITY  | SCANNING_FREQ | SCANNING_FREQ_SPREAD | RATTLES_FUNCTION_TABLE | RUBBERS_FUNCTION_TABLE
al, ar    prepiano  ifreq, iNS, iD, iK, iT30, iB, iBCL, iBCR, imass*iMIDIvel, ifreqH*iMIDIvel, i(gkinit), ipos, \
                      ivel*iMIDIvel, isfreq, isspread, girattles, girubbers

al        dcblock2  al
ar        dcblock2  ar

aenv      linsegr   1, irel, 0

; EMERGENCY GATE - CUTS AUDIO OUT COMPLETELY IF prepiano STARTS TO EXPLODE ON ACCOUNT OF A PARTICULAR COMBINATION OF INPUT PARAMETERS
krms      rms       al     ; scan RMS of left channel
kgate     =         krms>i(gkMuteThresh)?0 : 1 ; gate 'on' or 'off' (1 or zero) depending on rms value
; if trigger(kgate,0.5,0)==1 then
; turnoff
; endif
agate     interp    kgate  ; interpolate to a-rate. agate will ramp from 1 to zero (or vice versa) across the duration of ksmps. This will be a bit smoother and less 'clicky' than a simple zero to 1 switch (i.e. if using 'upsamp')
ktrig     changed   kgate  ; trigger for updating FLTK indicator
krel      release          ; sense release
          if krel==1 then  ; always deactivate indicator when note is released
          endif

al        =         al * aenv * agate
ar        =         ar * aenv * agate
          outs      al*2.7, ar*2.7
END:
          endin
</CsInstruments>
<CsScore>
i 1 0 40
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 0   0.66 48 100
i 2 0.6 0.66 55 80
i 2 1.2 0.66 60 90
i 2 1.8 0.66 63 85
i 2 2.4 0.66 67 95
i 2 3   0.66 72 110
i 2 3.6 0.66 70 90
i 2 4.2 1.32 67 80
i 2 5.4 3    48 85
i 2 5.4 3    60 85
i 2 5.4 3    63 85
i 2 5.4 3    67 85
e
</CsScore>
</CsoundSynthesizer>
