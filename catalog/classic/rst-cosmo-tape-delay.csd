<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-tape-delay.csd: COSMO: Tape Delay
; Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; TapeDelay - 2i/2o - Named arguments

          opcode    TapeDelay, aa, aaS[]k[]
ainL, ainR, Snames[], kvalues[] xin

idlytime  init      -1
ifeed     init      -1
ifilter   init      -1
idist     init      -1
imod      init      -1
imix      init      -1
istereo   init      -1

kdlytime  init      0.2
kfeed     init      0.3
ifilter   init      0.5
kdist     init      0
kmod      init      0.2
kmix      init      0.4
kstereo   init      0

icnt      =         0
          while icnt < lenarray(Snames) do
          if strcmp("delaytime",Snames[icnt]) == 0 then
idlytime  =         icnt
          elseif strcmp("feedback",Snames[icnt]) == 0 then
ifeed     =         icnt
          elseif strcmp("filter",Snames[icnt]) == 0 then
ifilter   =         icnt
          elseif strcmp("distortion",Snames[icnt]) == 0 then
idist     =         icnt
          elseif strcmp("modulation",Snames[icnt]) == 0 then
imod      =         icnt
          elseif strcmp("mix",Snames[icnt]) == 0 then
imix      =         icnt
          elseif strcmp("stereo",Snames[icnt]) == 0 then
istereo   =         icnt
          endif
icnt      +=        1
          od

          if idlytime >= 0 then
kdlytime  =         kvalues[idlytime]
          endif
          if ifeed >= 0 then
kfeed     =         kvalues[ifeed]
          endif
          if ifilter >= 0 then
kfilter   =         kvalues[ifilter]
          endif
          if idist >= 0 then
kdist     =         kvalues[idist]
          endif
          if imod >= 0 then
kmod      =         kvalues[imod]
          endif
          if imix >= 0 then
kmix      =         kvalues[imix]
          endif
          if istereo >= 0 then
kstereo   =         kvalues[istereo]
          endif

; Controller value scalings

kdlytime  expcurve  kdlytime, 10
kdlytime  scale     kdlytime, 2000, 1
kfeed     scale     kfeed, 1.2, 0
kfilter   scale     kfilter, 12000, 200

kdist     init      0
kdist     scale     kdist, 1, 0

kmod      init      0.2
kmod      scale     kmod, 1, 0

kmix      scale     kmix, 1, 0

          if 1 == 1 then
Stime     sprintfk  "TapeDelay time: %dms", kdlytime

Sfb       sprintfk  "TapeDelay Feedback: %.2f%%", kfeed*100

Sfilt     sprintfk  "TapeDelay Filter: %.2fHz", kfilter

Sdist     sprintfk  "TapeDelay Distortion: %.2f", kdist

Smod      sprintfk  "TapeDelay Modulation: %.2f%%", kmod*100

Smix      sprintfk  "TapeDelay Mix: %.2f%%", kmix*100
          endif

kdlytime  port      kdlytime, 0.5
adlytime  interp    kdlytime

kmod      port      kmod, 0.5

; Delay code
aFeedL    init      0
aFeedR    init      0

ktime_mod =         1.01
kfeed_mod =         0.99
kfilter_mod =         1.1

kWowFreq  =         0.7                            ; 0.1 - 10Hz
kWow      oscil     kmod*0.01, kWowFreq
kWow      +=        1
; kFlutter = 0

          if kdlytime < 1.5 then
ktime_mod =         1
kWow      =         1
          endif

adlytime  *=        kWow

          if kstereo == 1 then

avDlyL    vdelay3   ainL + aFeedL, adlytime * ktime_mod, 3000
avDlyR    vdelay3   ainR + aFeedR, adlytime, 3000

aFeedL    lpf18     avDlyL * kfeed, kfilter, 0, kdist
aFeedR    lpf18     avDlyR * kfeed * kfeed_mod, kfilter * kfilter_mod, 0, kdist

aoutL     ntrpol    ainL, avDlyL, kmix
aoutR     ntrpol    ainR, avDlyR, kmix
          else
avDlyL    vdelay3   ainL + aFeedL, adlytime, 3000

aFeedL    lpf18     avDlyL * kfeed, kfilter, 0, kdist

aoutL     ntrpol    ainL, avDlyL, kmix
aoutR     =         aoutL
          endif

aoutL     =         2 * taninv(aoutL) / 3.1415927  ; limit output
aoutR     =         2 * taninv(aoutR) / 3.1415927  ; limit output

          xout      aoutL, aoutR
          endop

; TapeDelay - 1i/1o - Named arguments

          opcode    TapeDelay, a, aS[]k[]
ain, Snames[], kvalues[] xin

aout, a0  TapeDelay ain, ain, Snames, kvalues

          xout      aout

          endop

; TapeDelay - 1i/2o - Named arguments

          opcode    TapeDelay, aa, aS[]k[]
ain, Snames[], kvalues[] xin

aoutL, aoutR TapeDelay ain, ain, Snames, kvalues

          xout      aoutL, aoutR

          endop

; TapeDelay - 1i/1o - Fixed arguments

          opcode    TapeDelay, a, akkkkO
ain, kdlytime, kfeed, kfilter, kmix, kstereo xin

Sargs[]   fillarray "delaytime", "feedback", "filter", "mix", "stereo"
; kvalues[] fillarray kdlytime, kfeed, kfilter, kmix
kvalues[] init      5
kvalues[0] =         kdlytime
kvalues[1] =         kfeed
kvalues[2] =         kfilter
kvalues[3] =         kmix
kvalues[4] =         kstereo

aout      TapeDelay ain, Sargs, kvalues

          xout      aout
          endop

; TapeDelay - 1i/2o - Fixed arguments

          opcode    TapeDelay, aa, akkkkO
ain, kdlytime, kfeed, kfilter, kmix, kstereo xin

aOutL     TapeDelay ain, kdlytime, kfeed, kfilter, kmix, kstereo
aOutR     TapeDelay ain, kdlytime, kfeed, kfilter, kmix, kstereo

          xout      aOutL, aOutR
          endop

; TapeDelay - 2i/2o - Fixed arguments

          opcode    TapeDelay, aa, aakkkkO
ainL, ainR, kdlytime, kfeed, kfilter, kmix, kstereo xin

aOutL     TapeDelay ainL, kdlytime, kfeed, kfilter, kmix, kstereo
aOutR     TapeDelay ainR, kdlytime, kfeed, kfilter, kmix, kstereo

          xout      aOutL, aOutR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1             ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                            ; Mix, 0 to 1

; Use analog input 1 to control Time
kTime     init      0.5                            ; Time, 0 to 1

; Use analog input 2 to control Feed
kFeed     init      0.5                            ; Feed, 0 to 1

; Use analog input 3 to control Filt
kFilt     init      0.5                            ; Filter, 0 to 1

; All arguments are normalized (0-1)

; TapeDelay Arguments: DelayTime, Feedback, Filter, Mix [, StereoMode]
; TapeDelay Defaults:  0.2, 0.4, 0.5, 0.4 [, 0]
aL, aR    TapeDelay aL, aR, kTime, kFeed, kFilt, kMix, 0

          outs      aL*2.2, aR*2.2

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
