<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-frequency-shifter.csd: Frequency Shifter with Feedback
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Iain McCurdy, 2012
; http://iainmccurdy.org/csound.html
; Frequency shifter effect based around the hilbert filter.

gisine    ftgen     0, 0, 4096, 10, 1                   ; A SINE WAVE SHAPE
gicos     ftgen     0, 0, 4096, 11, 1                   ; A COSINE WAVE SHAPE
gishapes  ftgen     0, 0, 8, -2, 0, 1, 2, 4, 5

          opcode    FreqShifter, a, akkki
adry, kmix, kfshift, kfback, ifn xin                    ; READ IN INPUT ARGUMENTS
kWet      limit     kmix*2, 0, 1
kDry      limit     (1-kmix)*2, 0, 1
aFS       init      0                                   ; INITILISE FEEDBACK SIGNAL (FOR FIRST K-PASS)
ain       =         adry + (aFS * kfback)               ; ADD FEEDBACK SIGNAL TO INPUT (AMOUNT OF FEEDBACK CONTROLLED BY 'Feedback Gain' SLIDER)
areal, aimag hilbert   ain                              ; HILBERT OPCODE OUTPUTS TWO PHASE SHIFTED SIGNALS, EACH 90 OUT OF PHASE WITH EACH OTHER
; QUADRATURE OSCILLATORS. I.E. 90 OUT OF PHASE WITH RESPECT TO EACH OTHER
; OUTUTS OPCODE AMPLITUDE | FREQ. | FUNCTION_TABLE | INITIAL_PHASE (OPTIONAL;DEFAULTS TO ZERO)
asin      oscili    1, kfshift, ifn, 0
acos      oscili    1, kfshift, ifn, 0.25
; RING MODULATE EACH SIGNAL USING THE QUADRATURE OSCILLATORS AS MODULATORS
amod1     =         areal * acos
amod2     =         aimag * asin
; UPSHIFTING OUTPUT
aFS       =         (amod1 - amod2)
aout      sum       aFS*kWet, adry*kDry                 ; CREATE WET/DRY MIX
          xout      aout                                ; SEND AUDIO BACK TO CALLER INSTRUMENT
          endop

          opcode    CabbageRadio2, k, SS                ; change opcode name and number is string variable inputs
S1, S2    xin                                           ; add string inputs for the required number of inputs
kon       =         0
koff      =         0
ksum      =         0
ktrigsum  =         0

kS1       chnget    S1
ksum      =         ksum + kS1
konS1     trigger   kS1, 0.5, 0
ktrigsum  =         ktrigsum + konS1
kS2       chnget    S2
ksum      =         ksum + kS2
konS2     trigger   kS2, 0.5, 0
ktrigsum  =         ktrigsum + konS2                    ; add macro expansions for the required number of radio buttons

          if ktrigsum>0 then

          if konS1!=1 then
          chnset    koff, S1
          else
kval      =         1
          endif
          if konS2!=1 then
          chnset    koff, S2
          else
kval      =         2
          endif                                         ; add macro expansions for the required number of radio buttons

          endif

kval      =         (ksum=0?0 : kval)
          xout      kval
          endop

          instr     1
kporttime linseg    0, 0.001, 1
koff      =         0
kmix      init      0.5                                 ; Mix, 0 to 1
kfreq     init      -50                                 ; Frequency, -4000 to 4000
kmult     init      0.1                                 ; Mult, -1 to 1
kport     init      0.1                                 ; Portamento, 0 to 30
kfshift   portk     kfreq*kmult, kporttime*kport
kfback    init      0.6                                 ; Feedback, 0 to 0.75
klevel    init      1                                   ; Level, 0 to 1
kpolarity init      1                                   ; Polarity, 1 to 3: Positive | Negative | Dual
kStereoMode CabbageRadio2 "r1", "r2"                    ; call UDO
kZeroFreq init      0                                   ; Zero frequency
ktrig     changed   kZeroFreq
          if ktrig=1 then
          chnset    koff, "freq"
          endif
kModOnOff init      0                                   ; LFO modulate frequency
kLFOShape init      7                                   ; Shape, 1 to 7: Sine | Triangle | Square | Saw Up | Saw Down | Rand.S&H | Rand.Spline
kLFORate  init      1.5                                 ; Rate, 0 to 30
kLFOMin   init      -600                                ; Minimum, -2000 to 2000
kLFOMax   init      600                                 ; Maximum, -2000 to 2000
kPanSpread init      1                                  ; Pan modulation, 0 to 1
kSyncLFO  init      0                                   ; Sync LFO

kinput    init      1                                   ; Input, 1 to 3: Live | Tone | Noise
          if kinput=1 then
a1        diskin2   "fox.wav", 1, 0, 1                  ; the live input
a2        =         a1
          elseif kinput=2 then
a1        oscils    0.2, 300, 0
a2        =         a1
          else
a1        pinkish   0.2
a2        pinkish   0.2
          endif

          if kModOnOff=1 then
ktrig     changed   kLFOShape, kSyncLFO
          if ktrig==1 then
          reinit    RESTART_LFO
          endif
RESTART_LFO:
          if i(kLFOShape)=6 then
kLFOFreq  randomh   kLFOMin, kLFOMax, kLFORate
          elseif i(kLFOShape)=7 then                    ; random spline
; kLFOFreq randomi kLFOMin,kLFOMax,kLFORate,1
; kLFOFreq portk kLFOFreq,1/kLFORate
kLFOFreq  rspline   kLFOMin, kLFOMax, kLFORate, kLFORate*2
          else
ishape    table     i(kLFOShape)-1, gishapes
kLFOFreq  lfo       1, kLFORate, ishape
kLFOFreq  scale     (kLFOFreq*0.5)+0.5, kLFOMin, kLFOMax
          endif
          rireturn
          endif

kfshift   =         kfshift+kLFOFreq

ktrig     changed   kStereoMode
          if ktrig=1 then
          reinit    RESTART_FREQUENCY_SHIFTERS
          endif
RESTART_FREQUENCY_SHIFTERS:
          if kpolarity=1 then                           ; polarity is positive...
a1        FreqShifter a1, kmix, kfshift, kfback, gisine
          if i(kStereoMode)=2 then
a2        FreqShifter a2, kmix, kfshift, kfback, gicos  ; cosine version
          else
a2        FreqShifter a2, kmix, kfshift, kfback, gisine
          endif
          elseif kpolarity=2 then                       ; polarity is negative...
a1        FreqShifter a1, kmix, -kfshift, kfback, gisine
          if i(kStereoMode)=2 then
a2        FreqShifter a2, kmix, -kfshift, kfback, gicos ; cosine version
          else
a2        FreqShifter a2, kmix, -kfshift, kfback, gisine
          endif
          else                                          ; polarity is dual...
aa        FreqShifter a1, kmix, kfshift, kfback, gisine ; positive
          if i(kStereoMode)=2 then
ab        FreqShifter a2, kmix, kfshift, kfback, gicos  ; cosine version
          else
ab        FreqShifter a2, kmix, kfshift, kfback, gisine
          endif
ac        FreqShifter a1, kmix, -kfshift, kfback, gisine ; negative
          if i(kStereoMode)=2 then
ad        FreqShifter a2, kmix, -kfshift, kfback, gicos ; cosine version
          else
ad        FreqShifter a2, kmix, -kfshift, kfback, gisine
          endif
          rireturn

a1        =         (aa+ac)*0.5                         ; sum positive and negative and attenuate
a2        =         (ab+ad)*0.5
          endif

          if kModOnOff=1 then
kpan      randomi   0.5-(kPanSpread*0.5), 0.5+(kPanSpread*0.5), kLFORate, 1
kpan      portk     kpan, 1/kLFORate
a1        =         a1 * sin(kpan*1.5707963)
a2        =         a2 * cos(kpan*1.5707963)
; a1 = a1*kpan
; a2 = a2*(1-kpan)
          endif

a1        =         a1 * klevel                         ; scale using level control
a2        =         a2 * klevel
          outs      a1*.38, a2*.38
          endin
</CsInstruments>
<CsScore>
i 1 0 36
</CsScore>
</CsoundSynthesizer>
