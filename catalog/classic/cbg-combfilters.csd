<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cbg-combfilters.csd: Five Tuned Comb Filters
; Iain McCurdy. From The Csound Catalog: Cabbage Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

          instr     1
kFREQ     =         1      ; Frequency, 0.2 to 2
kFreq1    =         300    ; Set 1: Frequency, 50 to 4000
kFreq2    =         410    ; Set 2: Frequency, 50 to 4000
kFreq3    =         133    ; Set 3: Frequency, 50 to 4000
kFreq4    =         101    ; Set 4: Frequency, 50 to 4000
kFreq5    =         237    ; Set 5: Frequency, 50 to 4000

kRES      init      1      ; Filter: Resonance, 0 to 1
kRes1     init      0.98   ; Set 1: Resonance, 0 to 1
kRes2     init      0.98   ; Set 2: Resonance, 0 to 1
kRes3     init      0.98   ; Set 3: Resonance, 0 to 1
kRes4     init      0.98   ; Set 4: Resonance, 0 to 1
kRes5     init      0.98   ; Set 5: Resonance, 0 to 1

kLP       =         1      ; Filter: Lowpass, 0 to 1
kLP1      =         12000  ; Set 1: Lowpass, 0 to 18000
kLP2      =         12000  ; Set 2: Lowpass, 0 to 18000
kLP3      =         12000  ; Set 3: Lowpass, 0 to 18000
kLP4      =         12000  ; Set 4: Lowpass, 0 to 18000
kLP5      =         12000  ; Set 5: Lowpass, 0 to 18000

kGAIN     =         0.5    ; Gain, 0 to 1
kGain1    =         1      ; Set 1: Gain, 0 to 1
kGain2    =         1      ; Set 2: Gain, 0 to 1
kGain3    =         1      ; Set 3: Gain, 0 to 1
kGain4    =         1      ; Set 4: Gain, 0 to 1
kGain5    =         1      ; Set 5: Gain, 0 to 1

kMIX      =         1      ; Mix, 0 to 1

kInGain   =         0.5    ; In gain, 0 to 1
kInLPOn   init      0      ; Filter: Lowpass on
kInLP     =         20000  ; In lowpass, 20 to 20000
kInHPOn   init      0      ; Filter: Highpass on
kInHP     =         20     ; In highpass, 20 to 20000

kQuantise init      0      ; Quantize
          if kQuantise==1 then
kFreq1    =         cpsmidinn(round(ftom(kFreq1)))
kFreq2    =         cpsmidinn(round(ftom(kFreq2)))
kFreq3    =         cpsmidinn(round(ftom(kFreq3)))
kFreq4    =         cpsmidinn(round(ftom(kFreq4)))
kFreq5    =         cpsmidinn(round(ftom(kFreq5)))
          endif

kPortTime linseg    0, 0.01, 0.05

kFREQ     portk     kFREQ, kPortTime
kFreq1    portk     kFreq1, kPortTime
kFreq2    portk     kFreq2, kPortTime
kFreq3    portk     kFreq3, kPortTime
kFreq4    portk     kFreq4, kPortTime
kFreq5    portk     kFreq5, kPortTime

kLP       portk     kLP, kPortTime
kLP1      portk     kLP1, kPortTime
kLP2      portk     kLP2, kPortTime
kLP3      portk     kLP3, kPortTime
kLP4      portk     kLP4, kPortTime
kLP5      portk     kLP5, kPortTime

kGAIN     portk     kGAIN, kPortTime
kGain1    portk     kGain1, kPortTime
kGain2    portk     kGain2, kPortTime
kGain3    portk     kGain3, kPortTime
kGain4    portk     kGain4, kPortTime
kGain5    portk     kGain5, kPortTime

kMIX      portk     kMIX, kPortTime

kInGain   portk     kInGain, kPortTime
kInLP     portk     kInLP, kPortTime
kInHP     portk     kInHP, kPortTime

kLiveInput init      1     ; Live
kTestInput init      0     ; Test
          if kLiveInput==1 then
aL        diskin2   "fox.wav", 1, 0, 1 ; the live input
aR        =         aL
          else
aL        noise     0.1, 0
aR        noise     0.1, 0
          endif

aL        *=        kInGain
aR        *=        kInGain

          if kInLPOn==1 then
aL        butlp     aL, kInLP
aR        butlp     aR, kInLP
          endif

          if kInHPOn==1 then
aL        buthp     aL, kInHP
aR        buthp     aR, kInHP
          endif

a1L       wguide1   aL, a(kFreq1*kFREQ), kLP1*kLP, kRes1*kRES
a2L       wguide1   aL, a(kFreq2*kFREQ), kLP2*kLP, kRes2*kRES
a3L       wguide1   aL, a(kFreq3*kFREQ), kLP3*kLP, kRes3*kRES
a4L       wguide1   aL, a(kFreq4*kFREQ), kLP4*kLP, kRes4*kRES
a5L       wguide1   aL, a(kFreq5*kFREQ), kLP5*kLP, kRes5*kRES

a1R       wguide1   aR, a(kFreq1*kFREQ), kLP1*kLP, kRes1*kRES
a2R       wguide1   aR, a(kFreq2*kFREQ), kLP2*kLP, kRes2*kRES
a3R       wguide1   aR, a(kFreq3*kFREQ), kLP3*kLP, kRes3*kRES
a4R       wguide1   aR, a(kFreq4*kFREQ), kLP4*kLP, kRes4*kRES
a5R       wguide1   aR, a(kFreq5*kFREQ), kLP5*kLP, kRes5*kRES

aMixL     sum       a1L*a(kGain1), a2L*a(kGain2), a3L*a(kGain3), a4L*a(kGain4), a5L*a(kGain5)
aMixR     sum       a1R*a(kGain1), a2R*a(kGain2), a3R*a(kGain3), a4R*a(kGain4), a5R*a(kGain5)

aMixL     ntrpol    aL, aMixL, kMIX
aMixR     ntrpol    aR, aMixR, kMIX

          outs      (aMixL*a(kGAIN))*.7, (aMixR*a(kGAIN))*.7
          endin
</CsInstruments>
<CsScore>
i 1 0 24
e 25
</CsScore>
</CsoundSynthesizer>
