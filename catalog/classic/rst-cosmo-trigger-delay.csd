<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-cosmo-trigger-delay.csd: COSMO: Trigger Delay
; Iain McCurdy and Bernt Isak Wærstad. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Default argument values

; Toggle printing on/off

; Triggerelay

          opcode    TriggerDelay, aa, aakkkkkkkkkkk

ainL, ainR, kthreshold, kdly1, kdly2, kfback1, kfback2, kwidth, klevel, kporttime, kcf, kbw, kmix xin

; Controller value scalings

kthreshold expcurve  kthreshold, 10
kthreshold scale     kthreshold, 1, 0.0001
kthreshold init      0.1

kdly1     expcurve  kdly1, 10
kdly1     scale     kdly1, 2, 0.0001
kdly1     init      0.0001

kdly2     expcurve  kdly2, 10
kdly2     scale     kdly2, 2, 0.0001
kdly2     init      0.1

kfback1   scale     kfback1, 1.2, 0
kfback1   init      0.5

kfback2   scale     kfback2, 1.2, 0
kfback2   init      0.9

kwidth    scale     kwidth, 1, 0
kwidth    init      1

klevel    scale     klevel, 1, 0
klevel    init      1

kporttime expcurve  kporttime, 10
kporttime scale     kporttime, 5, 0
kporttime init      0.01

kcf       logcurve  kcf, 0.05
kcf       scale     kcf, 10000, 50
kcf       init      5000

kbw       expcurve  kbw, 30
kbw       scale     kbw, 22050, 600
kbw       init      4000

kmix      scale     kmix, 1, 0
kmix      init      0.5

          if 0 == 1 then

Scut      sprintfk  "Threshold: %f", kthreshold

Scut      sprintfk  "Delay time 1: %fs", kdly1

Scut      sprintfk  "Delay time 2: %fs", kdly2

Sfb       sprintfk  "Feedback 1: %f", kfback1

Sfb       sprintfk  "Feedback 2: %f", kfback2

Smix      sprintfk  "Stereo Width: %f", kwidth

Smix      sprintfk  "Level: %f", klevel

Smix      sprintfk  "Port time: %f", kporttime

Slpf      sprintfk  "Dly Feed LPF Cutoff: %d", kcf

Slpf      sprintfk  "Bandwidth: %d", kbw

Smix      sprintfk  "Delay Mix: %f", kmix

          endif

krms      rms       (ainL+ainR)

ktrig     trigger   krms, kthreshold, 0

Strig     sprintfk  "%d new delay triggered!", ktrig

kdly      trandom   ktrig, 0, 1
kdly      expcurve  kdly, 8
kMinDly   min       kdly1, kdly2
kdly      =         (kdly * abs(kdly2 - kdly1) ) + kMinDly

kramp     linseg    0, 0.001, 1

kcf       portk     kcf, kramp * 0.05
kbw       portk     kbw, kramp * 0.05

kdly      portk     kdly, kporttime*kramp
atime     interp    kdly

kfback    trandom   ktrig, kfback1, kfback2

; offset delay (no feedback)
abuf      delayr    5
afirst    deltap3   atime
afirst    butbp     afirst, kcf, kbw
          delayw    ainL

; left channel delay (note that 'atime' is doubled)
abuf      delayr    10                  ;
atapL     deltap3   atime*2
atapL     clip      atapL, 0, 0.9
atapL     butbp     atapL, kcf, kbw
          delayw    afirst+(atapL*kfback)

; right channel delay (note that 'atime' is doubled)
abuf      delayr    10
atapR     deltap3   atime*2
atapR     clip      atapR, 0, 0.9
atapR     butbp     atapR, kcf, kbw
          delayw    ainR+(atapR*kfback)

; create width control. note that if width is zero the result is the same as 'simple' mode
atapL     =         afirst+atapL+(atapR*(1-kwidth)) * klevel
atapR     =         atapR+(atapL*(1-kwidth)) * klevel

; amixL  ntrpol  ainL, atapL, kmix ;CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL
; amixR  ntrpol  ainR, atapR, kmix ;CREATE A DRY/WET MIX BETWEEN THE DRY AND THE EFFECT SIGNAL

amixL     =         (ainL * (1-kmix)) + (atapL * kmix)
amixR     =         (ainR * (1-kmix)) + (atapR * kmix)

          xout      amixL, amixR
          endop

          instr     1
aL        diskin2   "fox.wav", 1, 0, 1  ; the live input
aR        =         aL

; Use analog input 0 to control Mix
kMix      init      0.6                 ; Mix, 0 to 1

; Use analog input 1 to control DelMax
kDelMax   init      0.5                 ; Delay maximum, 0 to 1

; Use analog input 2 to control FeedMax
kFeedMax  init      0.5                 ; Feed maximum, 0 to 1

; Use analog input 3 to control Cut
kCut      init      0.5                 ; Cut, 0 to 1

; Use analog input 4 to control Band
kBand     init      0.5                 ; Band, 0 to 1

; All arguments are normalized (0-1)

; TriggerDelay Arguments:  Threshold, DelayTime Min, DelayTime Max, Feedback Min, Feedback Max, Width, Level, Portamento time, Cutoff frequency, Bandwidth, Dry/wet mix
; TriggerDelay Defaults: 0.1, 0.1, 0.2, 0.5, 0.9, 1, 1, 0.1, 0.5, 0.1, 0.5
aL, aR    TriggerDelay aL, aR, 0.1, kDelMax, 0.2, kFeedMax, 0.9, 1, 1, 0.1, kCut, kBand, kMix

          outs      aL, aR

          endin
</CsInstruments>
<CsScore>
i 1 0 16
</CsScore>
</CsoundSynthesizer>
