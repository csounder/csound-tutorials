<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mod-feedback.csd: An Instrument Made of Feedback
; Øyvind Brandtsegg. From The Csound Catalog: Dr.B's Models: Synthesis and Generative. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giSine    ftgen     0, 0, 65537, 10, 1

; pvs ftables
gifftsize =         256
giFftTabSize =         (gifftsize / 2)+1
gifna     ftgen     0, 0, giFftTabSize, 7, 0, giFftTabSize, 0  ; make ftable for pvs analysis
gifnf     ftgen     0, 0, giFftTabSize, 7, 0, giFftTabSize, 0  ; make ftable for pvs analysis
gi1       ftgen     0, 0, giFftTabSize, 7, 1, giFftTabSize, 1  ; all 1's
gifnaMod  ftgen     0, 0, giFftTabSize, 7, 0, giFftTabSize, 0  ; make ftable for modified pvs data
gifnaMod1 ftgen     0, 0, giFftTabSize, 7, 0, giFftTabSize, 0  ; make ftable for modified pvs data
gifnaMod2 ftgen     0, 0, giFftTabSize, 7, 0, giFftTabSize, 0  ; make ftable for modified pvs data
gifnaMorf ftgen     0, 0, 4, -2, gifnaMod2, gifnaMod1, gifnaMod2, gifnaMod1

; auto level adjust

          instr     91

ain       diskin2   "fox.wav", 1, 0, 1                         ; the live input

kWet      init      0.25                                       ; Auto level: Dry wet, 0 to 1
kRefLevel =         -9                                         ; Auto level: Ref level, -96 to 0
kRefLevel =         ampdbfs(kRefLevel)*0.66
kLevelRate =         2                                         ; how fast can the level adjustments happen
kMaxLevelFact init      12                                     ; Auto level: Maximum fact, 1 to 20
kLowThreshold =         -50                                    ; Auto level: Low threshold, -96 to 0
kLowThreshold =         ampdbfs(kLowThreshold)

krmsOut   init      1
kLevel    init      1
aLevel    init      1
krmsIn    rms       ain
krmsIn    =         krmsIn * 2.5                               ; empirical calibration
kLevel    divz      kRefLevel, krmsIn, 1                       ; calculate new output level
kLevel    =         (krmsIn < kLowThreshold ? 1 : kLevel)      ; do not amplify more if input signal is below noise threshold
kLevel    limit     kLevel, 0, kMaxLevelFact                   ; limit output level range
kLevel    tonek     kLevel, kLevelRate
aLevel    interp    kLevel
aLevel    tone      aLevel, kLevelRate
aout      =         ain * aLevel
aout      =         (aout*kWet) + ain*(1-kWet)
          chnset    aout, "audio1"

          endin

; adaptive EQ
          instr     93

ain       chnget    "audio1"
          denorm    ain

iwtype    =         1
fsin      pvsanal   ain, gifftsize, gifftsize/4, gifftsize, iwtype
kflag     pvsftw    fsin, gifna, gifnf                         ; export amps and freqs to table,

; input parameters
kpvsNumBands init      3                                       ; Adaptive EQ: Number of bands, 1 to 20
kpvsAmpMod init      0.61                                      ; Adaptive EQ: Attenuation, 0 to 1
kpvsResponseTime init      1.6                                 ; Adaptive EQ: Response time, 0.8 to 4
kpvsSmoothTime init      0.45                                  ; Adaptive EQ: Smooth time, 0.01 to 0.5
kpvsResponseCps divz      1, kpvsResponseTime, 1
kmetro    metro     kpvsResponseCps
kdoflag   init      0
kdoflag   =         kdoflag + kmetro
kswitch   init      1
kswitch   =         (kswitch == 1 ? kswitch + kmetro : kswitch - kmetro)

; copy pvs data from table to array
; modify amplitude of single bin
; repeat the above N number of times
; transfer array to pvs data

          if (kdoflag > 0) && (kflag > 0) then
; copy pvs data from table to array
kArr2[]   init      giFftTabSize-2
kArrM[]   init      giFftTabSize-2
          copyf2array kArr2, gifna
          copyf2array kArrM, gi1

kcount    =         0
process:
kMax, kMaxIndx maxarray  kArr2
kArr2[kMaxIndx] =         0
kArrM[kMaxIndx] =         0
kcount    =         kcount + 1
          if kcount < kpvsNumBands then
          kgoto process
          endif

          if kswitch == 1 then
          copya2ftab kArrM, gifnaMod2
          reinit    morftable
          else
          copya2ftab kArrM, gifnaMod1

          reinit    morftable
          endif

kdoflag   =         0
          endif

morftable:
iswitch   =         i(kswitch)
kikinterp =         kpvsSmoothTime*kpvsResponseTime
ikinterp  =         i(kikinterp)
kmorfindx linseg    iswitch, ikinterp, iswitch+1, 1, iswitch+1
          ftmorf    kmorfindx, gifnaMorf, gifnaMod
          rireturn

; resynth unmodified
aclean    pvsynth   fsin
; modify and resynth
fsout     pvsmaska  fsin, gifnaMod, kpvsAmpMod
amod      pvsynth   fsout
          chnset    amod, "audio1"

          endin

; A homing filter, the filter's cutoff frequency slowly homes in on the most prominent frequency/pitch

          instr     95
a1        chnget    "audio1"
adenorm   rnd31     1, 1
a1        =         a1 + (adenorm*0.00000000000000000001)

kWet      init      1                                          ; Homing filter: Dry wet, 0 to 1
kFiltFreq init      0.4                                        ; Homing filter: Rate, 0.05 to 2
kStrength1 init      0.4                                       ; Homing filter: Amount 1, 0 to 1
kFiltQ1   init      0.55                                       ; Homing filter: Q1, 0.01 to 0.8
kStrength2 init      0.4                                       ; Homing filter: Amount 2, 0 to 1
kFiltQ2   init      0.55                                       ; Homing filter: Q2, 0.01 to 0.8
kStrength3 init      0.4                                       ; Homing filter: Amount 3, 0 to 1
kFiltQ3   init      0.55                                       ; Homing filter: Q3, 0.01 to 0.8

kamp      rms       a1
acps, alock plltrack  a1, 0.3, 20, 0.33, 20, 1500, 0.000000000000000000001
kcps1     downsamp  acps
kcps      limit     kcps1, 20, 15000
kcps      tonek     kcps, kFiltFreq
kamp      tonek     kamp*50, kFiltFreq
; atest  oscil kamp, kcps, giSine
kdamp     =         1-(kamp*kStrength1)
kgain     limit     kdamp, 0.01, 1
a2        pareq     a1, kcps, kgain, kFiltQ1

kamp      rms       a2
ihopsize  =         512
imedianSize =         ihopsize
kcps2a, kamp2 ptrack    a2, ihopsize
kcps2b    init      100
kcps2b    =         (kcps2a > 1400 ? kcps2b : kcps2a)          ; avoid high intermittencies
kcps2     init      100
kcps2     =         (kamp < 0.04 ? kcps2 : kcps2b)             ; don't track (keep last value) at low amplitude
kcps2     mediank   kcps2, imedianSize, imedianSize

; acps,alock plltrack a2, 0.3
; kcps  downsamp acps
kcps      limit     kcps2, 20, 15000
kcps      tonek     kcps, kFiltFreq
kamp      tonek     kamp*50, kFiltFreq
kdamp     =         1-(kamp*kStrength2)
kgain     limit     kdamp, 0.01, 1
a3        pareq     a2, kcps, kgain, kFiltQ2

acps, alock plltrack  a3, 0.3, 20, 0.33, 20, 1500, 0.000000000000000000001
kcps3     downsamp  acps

; Stest  sprintfk "cps 1,2,3 %i %i %i", kcps1, kcps2, kcps3
; ktick  metro 1
; puts Stest, ktick+1

kcps      limit     kcps3, 20, 15000
kcps      tonek     kcps, kFiltFreq
kamp      tonek     kamp*50, kFiltFreq
; atest  oscil kamp, kcps, giSine
kdamp     =         1-(kamp*kStrength3)
kgain     limit     kdamp, 0.01, 1
a4        pareq     a3, kcps, kgain, kFiltQ3
aout      =         a4*kWet+(a1*(1-kWet))

          chnset    aout, "audio1"
          endin

          instr     97
a1        chnget    "audio1"
kvol      init      -5                                         ; Master, -10 to 6
kvol      tonek     ampdbfs(kvol), 10
avol      interp    kvol
avol      butterlp  avol, 20
          outs      (a1*avol)*.22, (a1*avol)*.22
          endin
</CsInstruments>
<CsScore>
i 91 0 60  ; autolevel
i 93 0 60  ; adaptive eq
i 95 0 60  ; homing filter
i 97 0 60  ; output
e
</CsScore>
</CsoundSynthesizer>
