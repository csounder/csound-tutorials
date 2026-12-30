<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cps-gogins-drone-2.csd: Drone II
; Michael Gogins. From The Csound Catalog: Compositions in Csound. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; sr = 48000
; ksmps = 10

gkslider1 init      0
gkslider2 init      0
gkslider3 init      0
gkslider4 init      0
gkslider5 init      0
gkbutt1   init      0
gkbutt2   init      0
gkbutt3   init      0
gkbutt4   init      0
gkbutt5   init      0
gktrackpadx init      0
gktrackpady init      0

gkMasterLevel init      1.0
gkDistortFactor init      0.4
gkFirstHarmonic init      0.4
gkVolume  init      .15
gkReverbscFeedback init      0.92
gkpitchmod init      1.0
gkbritel  init      -2
gkbriteh  init      3
gkbritels init      .0002
gkbritehs init      2.5

gareverb1 init      0
gareverb2 init      0
gazero    init      0

          connect   "ChebyDrone", "outleft", "ReverbLeft", "inleft"
          connect   "ChebyDrone", "outright", "ReverbRight", "inright"
          connect   "Chebyshev", "outleft", "ReverbLeft", "inleft"
          connect   "Chebyshev", "outright", "ReverbRight", "inright"
          connect   "Hboscil", "outleft", "ReverbLeft", "inleft"
          connect   "Hboscil", "outright", "ReverbRight", "inright"
          connect   "Xanadu1", "outleft", "ReverbLeft", "inleft"
          connect   "Xanadu1", "outright", "ReverbRight", "inright"
          connect   "ReverbLeft", "outleft", "MasterOutput", "inleft"
          connect   "ReverbRight", "outright", "MasterOutput", "inright"

          alwayson  "Controls"
          alwayson  "VariablesForControls"
          alwayson  "ReverbLeft"
          alwayson  "ReverbRight"
          alwayson  "MasterOutput"

gisine    ftgen     0, 0, 65536, 10, 1
gioctfn   ftgen     0, 0, 65536, -19, 1, 0.5, 270, 0.5
giharmonics ftgen     0, 0, 65536, 10, 3, 0, 2, 1, 0, 2, 0, 2
giwaveshaping ftgen     0, 0, 65536, 13, 1, 1, 0, 1, 0, 2, 2, 1
          instr     1999          ; the end
          event_i   "e", 0, 180
          endin

          instr     ChebyDrone
k1        init      .5
k2        init      .05
k3        init      .1
k4        init      .2
k5        init      .1
k6        init      .05
k7        init      .1
k8        init      0
k9        init      0
k10       init      0
k1        =         gkslider1
k2        =         gkslider2
k3        =         gkslider3
k4        =         gkslider4
k5        =         gkslider5
kwaveform init      0
iattack   init      40.0
idecay    init      40.0
isustain  init      p3 - iattack
p3        =         p3 + idecay
; print p1, p2, p3, p4, p5, p6
ifundamental =         p4
inumerator =         p5
idenominator =         p6
ivelocity =         p7
ipan      =         p8
iratio    =         inumerator / idenominator
ihertz    =         ifundamental * iratio
iamp      =         ampdb(ivelocity)
kenvelope transeg   0.0, iattack / 2.0, 2.5, iamp / 2.0, iattack / 2.0, -2.5, iamp, isustain, 0.0, iamp, idecay / 2.0, \
                      2.5, iamp / 2.0, idecay / 2.0, -2.5, 0.
isine     ftgenonce 0, 0, 65536, 10, 1, 0, .02
          if kwaveform == 0 then
asignal   poscil3   1, ihertz, isine
          endif
          if kwaveform == 1 then
asignal   vco2      1, ihertz, 8  ; integrated saw
          endif
          if kwaveform == 2 then
asignal   vco2      1, ihertz, 12 ; triangle
          endif
asignal   chebyshevpoly asignal, 0, k1, k2, k3, k4, k5, k6, k7, k8, k9, k10
asignal   =         asignal * kenvelope
aleft, aright pan2      asignal, ipan
          outleta   "outleft", aleft
          outleta   "outright", aright
          endin

          instr     Hboscil
iattack   init      40.0
idecay    init      40.0
isustain  init      p3 - iattack
p3        =         p3 + idecay
ifundamental =         p4
inumerator =         p5
idenominator =         p6
ivelocity =         p7
ipan      =         p8
iratio    =         inumerator / idenominator
ihertz    =         ifundamental * iratio * 3
iamp      =         ampdb(ivelocity) / 2
kenvelope transeg   0.0, iattack / 2.0, 2.5, iamp / 2.0, iattack / 2.0, -2.5, iamp, isustain, 0.0, iamp, idecay / 2.0, \
                      2.5, iamp / 2.0, idecay / 2.0, -2.5, 0.0
icps      =         ihertz
kamp      expseg    0.001, 0.02, 0.2, p3-0.01, 0.001
ktonemoddep jspline   0.01, 0.05, 0.2
ktonemodrte jspline   6, 0.1, 0.2
ktone     poscil3   ktonemoddep, ktonemodrte, gisine
kbrite    rspline   gkbritel, gkbriteh, gkbritels, gkbritehs
ibasfreq  init      icps
ioctcnt   init      3.5
iphs      init      0
; a1 hsboscil kamp, ktone, kbrite, ibasfreq, gisine, gioctfn, ioctcnt, iphs
a1        hsboscil  kenvelope, ktone, kbrite, ibasfreq, gisine, gioctfn, ioctcnt, iphs
amod      poscil3   0.25, ibasfreq*.3, gisine
arm       =         a1*amod
kmix      expseg    0.001, 0.01, rnd(1), rnd(3)+0.3, 0.001
kmix      =         .25
a1        ntrpol    a1, arm, kmix
; a1 pareq a1/10, 400, 15, .707
; a1 tone a1, 500
kpanrte   jspline   5, 0.05, 0.1
kpandep   jspline   0.9, 0.2, 0.4
kpan      poscil3   kpandep, kpanrte, gisine
a1, a2    pan2      a1, kpan
a1        delay     a1, rnd(0.1)
a2        delay     a2, rnd(0.11)
kenv      linsegr   1, 1, 0
kenv      =         kenvelope
a1        =         a1*kenv*.0037
a2        =         a2*kenv*.0038
          outleta   "outleft", a1
          outleta   "outright", a2
          endin

          instr     Chebyshev
iattack   init      40.0
idecay    init      40.0
isustain  init      p3 - iattack
p3        =         p3 + idecay
ifundamental =         p4
inumerator =         p5
idenominator =         p6
ivelocity =         p7
ipan      =         p8
iratio    =         inumerator / idenominator
ihertz    =         ifundamental * iratio
iamp      =         ampdb(ivelocity) * 2
kenvelope transeg   0.0, iattack / 2.0, 2.5, iamp / 2.0, iattack / 2.0, -2.5, iamp, isustain, 0.0, iamp, idecay / 2.0, \
                      2.5, iamp / 2.0, idecay / 2.0, -2.5, 0.0
asignal   gbuzz     kenvelope, ihertz, 3, gkFirstHarmonic, gkDistortFactor, gisine
asignal   =         asignal * gkVolume
; asignal vco2 kenvelope, ihertz, 12
; asignal poscil3 kenvelope, ihertz, giharmonics
; asignal distort asignal, gkDistortFactor * .4, giwaveshaping
aleft, aright pan2      asignal, ipan
          outleta   "outleft", aleft
          outleta   "outright", aright
          endin

          instr     ReverbscLeft
aleft     init      0
aleft     inleta    "inleft"
aleft, aright reverbsc  aleft, gazero, gkReverbscFeedback, 15000.
          outleta   "outleft", aleft
          endin

          instr     ReverbscRight
aleft     init      0
aright    inleta    "inright"
aleft, aright reverbsc  gazero, aright, gkReverbscFeedback, 15000.0
          outleta   "outright", aright
          endin

          instr     MasterOutput
aleft     inleta    "inleft"
aright    inleta    "inright"
aleft     *=        gkMasterLevel
aright    *=        gkMasterLevel
          outs      aleft/66873, aright/66873
          endin

          instr     ReverbLeft
; p4 = gain of reverb. Adjust empirically
; for desired reverb time. .6 gives
; a good small "live" room sound, .8
; a small hall, .9 a large hall,
; .99 an enormous stone cavern.

; p5 = amount of random pitch modulation
; for the delay lines. 1 is the "normal"
; amount, but this may be too high for
; held pitches such as piano tones.
; Adjust to taste.

; p6 = cutoff frequency of lowpass filters
; in feedback loops of delay lines,
; in Hz. Lower cutoff frequencies results
; in a sound with more high-frequency
; damping.

; 8 delay line FDN reverb, with feedback matrix based upon
; physical modeling scattering junction of 8 lossless waveguides
; of equal characteristic impedance. Based on Julius O. Smith III,
; "A New Approach to Digital Reverberation using Closed Waveguide
; Networks," Proceedings of the International Computer Music
; Conference 1985, p. 47-53 (also available as a seperate
; publication from CCRMA), as well as some more recent papers by
; Smith and others.
; Coded by Sean Costello, October 1999
itone     =         16000
asignal   inleta    "inleft"
afilt1    init      0
afilt2    init      0
afilt3    init      0
afilt4    init      0
afilt5    init      0
afilt6    init      0
afilt7    init      0
afilt8    init      0
idel1     =         (2473.000/sr)
idel2     =         (2767.000/sr)
idel3     =         (3217.000/sr)
idel4     =         (3557.000/sr)
idel5     =         (3907.000/sr)
idel6     =         (4127.000/sr)
idel7     =         (2143.000/sr)
idel8     =         (1933.000/sr)
; k1-k8 are used to add random pitch modulation to the
; delay lines. Helps eliminate metallic overtones
; in the reverb sound.
k1        randi     .001, 3.1, .06
k2        randi     .0011, 3.5, .9
k3        randi     .0017, 1.11, .7
k4        randi     .0006, 3.973, .3
k5        randi     .001, 2.341, .63
k6        randi     .0011, 1.897, .7
k7        randi     .0017, 0.891, .9
k8        randi     .0006, 3.221, .44
; apj is used to calculate "resultant junction pressure" for
; the scattering junction of 8 lossless waveguides
; of equal characteristic impedance. If you wish to
; add more delay lines, simply add them to the following
; equation, and replace the .25 by 2/N, where N is the
; number of delay lines.
apj       =         .25 * (afilt1 + afilt2 + afilt3 + afilt4 + afilt5 + afilt6 + afilt7 + afilt8)
adum1     delayr    1
adel1     deltapi   idel1 + k1 * gkpitchmod
          delayw    asignal + apj - afilt1
adum2     delayr    1
adel2     deltapi   idel2 + k2 * gkpitchmod
          delayw    asignal + apj - afilt2
adum3     delayr    1
adel3     deltapi   idel3 + k3 * gkpitchmod
          delayw    asignal + apj - afilt3
adum4     delayr    1
adel4     deltapi   idel4 + k4 * gkpitchmod
          delayw    asignal + apj - afilt4
adum5     delayr    1
adel5     deltapi   idel5 + k5 * gkpitchmod
          delayw    asignal + apj - afilt5
adum6     delayr    1
adel6     deltapi   idel6 + k6 * gkpitchmod
          delayw    asignal + apj - afilt6
adum7     delayr    1
adel7     deltapi   idel7 + k7 * gkpitchmod
          delayw    asignal + apj - afilt7
adum8     delayr    1
adel8     deltapi   idel8 + k8 * gkpitchmod
          delayw    asignal + apj - afilt8
; 1st order lowpass filters in feedback
; loops of delay lines.
afilt1    tone      adel1 * gkReverbscFeedback, itone
afilt2    tone      adel2 * gkReverbscFeedback, itone
afilt3    tone      adel3 * gkReverbscFeedback, itone
afilt4    tone      adel4 * gkReverbscFeedback, itone
afilt5    tone      adel5 * gkReverbscFeedback, itone
afilt6    tone      adel6 * gkReverbscFeedback, itone
afilt7    tone      adel7 * gkReverbscFeedback, itone
afilt8    tone      adel8 * gkReverbscFeedback, itone
; The outputs of the delay lines are summed
; and sent to the stereo outputs. This could
; easily be modified for a 4 or 8-channel
; sound system.
aout1     =         (afilt1 + afilt3 + afilt5 + afilt7)
aout2     =         (afilt2 + afilt4 + afilt6 + afilt8)
aleft     =         aout1 + aout2
; To the master output.
          outleta   "outleft", aleft
          endin

          instr     ReverbRight
; p4 = gain of reverb. Adjust empirically
; for desired reverb time. .6 gives
; a good small "live" room sound, .8
; a small hall, .9 a large hall,
; .99 an enormous stone cavern.

; p5 = amount of random pitch modulation
; for the delay lines. 1 is the "normal"
; amount, but this may be too high for
; held pitches such as piano tones.
; Adjust to taste.

; p6 = cutoff frequency of lowpass filters
; in feedback loops of delay lines,
; in Hz. Lower cutoff frequencies results
; in a sound with more high-frequency
; damping.

; 8 delay line FDN reverb, with feedback matrix based upon
; physical modeling scattering junction of 8 lossless waveguides
; of equal characteristic impedance. Based on Julius O. Smith III,
; "A New Approach to Digital Reverberation using Closed Waveguide
; Networks," Proceedings of the International Computer Music
; Conference 1985, p. 47-53 (also available as a seperate
; publication from CCRMA), as well as some more recent papers by
; Smith and others.
; Coded by Sean Costello, October 1999
itone     =         16000
asignal   inleta    "inright"
afilt1    init      0
afilt2    init      0
afilt3    init      0
afilt4    init      0
afilt5    init      0
afilt6    init      0
afilt7    init      0
afilt8    init      0
idel1     =         (2473.000/sr)
idel2     =         (2767.000/sr)
idel3     =         (3217.000/sr)
idel4     =         (3557.000/sr)
idel5     =         (3907.000/sr)
idel6     =         (4127.000/sr)
idel7     =         (2143.000/sr)
idel8     =         (1933.000/sr)
; k1-k8 are used to add random pitch modulation to the
; delay lines. Helps eliminate metallic overtones
; in the reverb sound.
k1        randi     .001, 3.1, .06
k2        randi     .0011, 3.5, .9
k3        randi     .0017, 1.11, .7
k4        randi     .0006, 3.973, .3
k5        randi     .001, 2.341, .63
k6        randi     .0011, 1.897, .7
k7        randi     .0017, 0.891, .9
k8        randi     .0006, 3.221, .44
; apj is used to calculate "resultant junction pressure" for
; the scattering junction of 8 lossless waveguides
; of equal characteristic impedance. If you wish to
; add more delay lines, simply add them to the following
; equation, and replace the .25 by 2/N, where N is the
; number of delay lines.
apj       =         .25 * (afilt1 + afilt2 + afilt3 + afilt4 + afilt5 + afilt6 + afilt7 + afilt8)
adum1     delayr    1
adel1     deltapi   idel1 + k1 * gkpitchmod
          delayw    asignal + apj - afilt1
adum2     delayr    1
adel2     deltapi   idel2 + k2 * gkpitchmod
          delayw    asignal + apj - afilt2
adum3     delayr    1
adel3     deltapi   idel3 + k3 * gkpitchmod
          delayw    asignal + apj - afilt3
adum4     delayr    1
adel4     deltapi   idel4 + k4 * gkpitchmod
          delayw    asignal + apj - afilt4
adum5     delayr    1
adel5     deltapi   idel5 + k5 * gkpitchmod
          delayw    asignal + apj - afilt5
adum6     delayr    1
adel6     deltapi   idel6 + k6 * gkpitchmod
          delayw    asignal + apj - afilt6
adum7     delayr    1
adel7     deltapi   idel7 + k7 * gkpitchmod
          delayw    asignal + apj - afilt7
adum8     delayr    1
adel8     deltapi   idel8 + k8 * gkpitchmod
          delayw    asignal + apj - afilt8
; 1st order lowpass filters in feedback
; loops of delay lines.
afilt1    tone      adel1 * gkReverbscFeedback, itone
afilt2    tone      adel2 * gkReverbscFeedback, itone
afilt3    tone      adel3 * gkReverbscFeedback, itone
afilt4    tone      adel4 * gkReverbscFeedback, itone
afilt5    tone      adel5 * gkReverbscFeedback, itone
afilt6    tone      adel6 * gkReverbscFeedback, itone
afilt7    tone      adel7 * gkReverbscFeedback, itone
afilt8    tone      adel8 * gkReverbscFeedback, itone
; The outputs of the delay lines are summed
; and sent to the stereo outputs. This could
; easily be modified for a 4 or 8-channel
; sound system.
aout1     =         (afilt1 + afilt3 + afilt5 + afilt7)
aout2     =         (afilt2 + afilt4 + afilt6 + afilt8)
aright    =         aout1 + aout2
          outleta   "outright", aright
          endin

          instr     Controls
gkslider1 init      0.771         ; Slider 2, 0 to 1
gkslider2 init      0.663         ; Slider 3, 0 to 1
gkslider3 init      0.494         ; Slider 4, 0 to 1
gkslider4 init      0.972         ; Slider 4 2, 0 to 1
gkslider5 init      0.90239       ; Slider 5, 0 to 1
gkbutt1   init      0             ; Button 1
gkbutt2   init      0             ; Button 2
gkbutt3   init      0             ; Button 3
gkbutt4   init      0             ; Button 4
gkbutt5   init      0             ; Button 5
gktrackpadx init      0.586       ; trackpad x
gktrackpady init      0.541       ; trackpad y
gkaccelerometerx chnget    "accelerometerX"
gkaccelerometery chnget    "accelerometerY"
gkaccelerometerz chnget    "accelerometerZ"
          endin

          instr     VariablesForControls
          if gkslider1 > 0 then
gkFirstHarmonic =         gkslider1 * 2
          endif
          if gkslider2 > 0 then
gkDistortFactor =         gkslider2 * 2
          endif
          if gkslider3 > 0 then
gkVolume  =         gkslider3 * 5
          endif
          if gktrackpady > 0 then
gkpitchmod =         gktrackpady * 2
          endif
          if gktrackpadx > 0 then
gkReverbscFeedback =         (2/3) + (gktrackpadx / 3)
          endif
kbutt1    trigger   gkbutt1, .5, 0
          if kbutt1 > 0 then
gkbritels =         gkbritels / 1.5
gkbritehs =         gkbritehs / 1.5
          endif
kbutt2    trigger   gkbutt2, .5, 0
          if kbutt2 > 0 then
gkbritels =         gkbritels * 1.5
gkbritehs =         gkbritehs * 1.5
          endif
          endin
</CsInstruments>
<CsScore>
i 1999 0 180  ; stops after 180 seconds
; Change the tempo, if you like.
t 0 30

; p1 p2 p3 p4 p5 p6 p7 p8
; insno onset duration fundamental numerator denominator velocity pan

; What I want here is just intonation C major 7, G major 7, G 7, C major with voice leading.

i 1 0 60 60 1  1  60 -0.875
i 1 0 180 60 3  2  60 0.000
i 1 0 60 60 28 15 60 0.875
; i 1 0 60 60 28 8 60 0.5

i 2 60 60 60 9  8 60 0.875
i 2 60 30 60 10 7 64 -0.875
i 2 90 30 60 4  3 68 0.875

i 3 120 60 60 1  1  64 -0.875
i 3 120 60 60 10 4  56 0.25
i 3 120 60 60 2  1  58 0.875
i 3 120 60 60 28 15 30 -0.25
s 10.0
</CsScore>
</CsoundSynthesizer>
