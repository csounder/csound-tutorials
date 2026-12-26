<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-reverb.csd: COSMO: Reverb
; Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Max and minimum values

; Reverb - 2 in / 2 out

          opcode    Reverb, aa, aaPVVO
ainL, ainR, kRev_Decay, kRev_Cutoff, kRev_Mix, kMode xin

kRev_Decay init      0.85
kRev_Cutoff init      0.5
kRev_Mix  init      0.5
kMode     init      0

kRev_Mix  limit     kRev_Mix, 0, 1
          if 0 == 1 then
Srev      sprintfk  "Reverb Mix: %f", kRev_Mix
          endif
kRev_Mix  port      kRev_Mix, 0.05

; Skip Reverb processing when mix is close to 0

          if (kRev_Mix > 0.01) then

          if kMode == 0 then

kRev_Decay scale     kRev_Decay, 1, 0.1
          if 0 == 1 then
Srev      sprintfk  "Reverb Decay [reverbsc]: %f", kRev_Decay
          endif
kRev_Decay port      kRev_Decay, 0.1

kRev_Cutoff scale     kRev_Cutoff, 12000, 200
          if 0 == 1 then
Srev      sprintfk  "Reverb Cutoff [reverbsc]: %f", kRev_Cutoff
          endif

; Empty buffer when switching reverb mode
          if (changed(kMode) == 1) then
arevL     =         0
arevR     =         0
          endif

arevL, arevR reverbsc  ainL, ainR, kRev_Decay, kRev_Cutoff

          elseif kMode == 1 then

kRoomSize scale     kRev_Decay, 1, 0.1
          if 0 == 1 then
Srev      sprintfk  "Reverb Room size [freeverb]: %f", kRoomSize
          endif
kRoomSize port      kRoomSize, 0.1

kHFMax    =         kRev_Cutoff / 12000
kHFMin    =         200 / 20000
kHFDamp   scale     kRev_Cutoff, kHFMax, kHFMin
          if 0 == 1 then
Srev      sprintfk  "Reverb HF Damp [freeverb]: %f", kHFDamp
          endif

; Empty buffer when switching reverb mode
          if (changed(kMode) == 1) then
arevL     =         0
arevR     =         0
          endif

arevL, arevR freeverb  ainL, ainR, kRoomSize, kHFDamp

          endif

aoutL     ntrpol    ainL, arevL, kRev_Mix
aoutR     ntrpol    ainR, arevR, kRev_Mix

          else
aoutL     =         ainL
aoutR     =         ainR
          endif

aoutL     =         2 * taninv(aoutL) / 3.1415927  ; limit output
aoutR     =         2 * taninv(aoutR) / 3.1415927  ; limit output

          xout      aoutL, aoutR
          endop

; Reverb - 1 in / 2 out

          opcode    Reverb, aa, aPVVO
ainMono, kRev_Decay, kRev_Cutoff, kRev_Mix, kMode xin

aL, aR    Reverb    ainMono, ainMono, kRev_Decay, kRev_Cutoff, kRev_Mix, kMode

          xout      aL, aR
          endop

; Reverb - 1 in / 1 out

          opcode    Reverb, a, aPVVO

ainMono, kRev_Decay, kRev_Cutoff, kRev_Mix, kMode xin

aL, aR    Reverb    ainMono, ainMono, kRev_Decay, kRev_Cutoff, kRev_Mix, kMode

          xout      aL + aR * 0.5
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1             ; the live input
aR        =         aL

; Use analog input 0 to control VerbMix
kVerbMix  init      0.6                            ; Reverb mix, 0 to 1

; Use analog input 1 to control VerbDecay
kVerbDecay init      0.5                           ; Reverb decay, 0 to 1

; Use analog input 2 to control VerbDamp
kVerbDamp init      0.5                            ; Reverb damp, 0 to 1

; All arguments are normalized (0-1)

; Reverb arguments: decay, cutoff, mix, mode
aL, aR    Reverb    aL, aR, kVerbDecay, kVerbDamp, kVerbMix, 1

          outs      aL*3.3, aR*3.3

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
