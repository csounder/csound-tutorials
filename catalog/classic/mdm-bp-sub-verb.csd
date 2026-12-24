<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-bp-sub-verb.csd: Bohlen-Pierce: Saw in a Costello Reverb
; Richard Boulanger. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ga1       init      0
ga2       init      0

gifn1     ftgen     1, 0, 16384, 10, 1, .5, .333333, .25, .2, .166667, .142857, .125, .111111, .1, .090909, .083333, .076923

; Chromatic Bohlen-Pierce Scale with Middle C root note - higher precision
gipierce  ftgen     22, 0, 32, -2, 13, 3, 261.625565, 60, 1/1, 4825/4434, 5794/4893, 8989/6976, 11146/7949, 3691/2419, \
                      16310/9823, 1646/911, 7257/3691, 8680/4057, 19573/8407, 21451/8467, 25504/9251, 3/1

; maxalloc 1, 12

          turnon    20
          instr     1999      ; the end
          event_i   "e", 0, 11
          endin

          instr     1

kvol      =         0.944882  ; controller 7, 0 to 1
kvol      port      kvol, .1

kpan      =         0.496063  ; controller 6, 1 to 0
kpan      port      kpan, .1

kflt      =         9512.6    ; controller 9, 300 to 12000
kflt      port      kflt, .1

icps      cpstuni   p4, gipierce
iamp      =         5000*p5/127

kenv      madsr     .02, .2, .9, .2

kcut      =         icps + kflt

; synth

a1        oscili    iamp, icps, 1
a2        oscili    iamp, icps + .1, 1
a3        oscili    iamp, icps - .1, 1

amix      =         (a1 + a2 + a3) / 3

aflt      resonx    amix, kcut, kcut*.65, 8, 2

asig      =         aflt * kvol * kenv

asig      clip      asig, 1, 18000
aL        =         asig*kpan
aR        =         asig*(1-kpan)
          outs      aL/96376, aR/96376
          vincr     ga1, aL*.44
          vincr     ga2, aR*.44
          endin

; Reverb
; Coded by Sean Costello, October 1999

          instr     20

          denorm    ga1, ga2

aLin      buthp     ga1, 111
aRin      buthp     ga2, 111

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

igain     =         .9        ; gain of reverb. Adjust empirically
; for desired reverb time. .6 gives
; a good small "live" room sound, .8
; a small hall, .9 a large hall,
; .99 an enormous stone cavern.

ipitchmod =         1         ; amount of random pitch modulation
; for the delay lines. 1 is the "normal"
; amount, but this may be too high for
; held pitches such as piano tones.
; Adjust to taste.

itone     =         820       ; Cutoff frequency of lowpass filters
; in feedback loops of delay lines,
; in Hz. Lower cutoff frequencies results
; in a sound with more high-frequency
; damping.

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

apj       =         .25 * (afilt1 + afilt2 + afilt3 + afilt4 + afilt5 +afilt6 + afilt7 + afilt8)

adum1     delayr    1
adel1     deltapi   idel1 + k1 * ipitchmod
          delayw    aLin + apj - afilt1

adum2     delayr    1
adel2     deltapi   idel2 + k2 * ipitchmod
          delayw    aRin + apj - afilt2

adum3     delayr    1
adel3     deltapi   idel3 + k3 * ipitchmod
          delayw    aLin + apj - afilt3

adum4     delayr    1
adel4     deltapi   idel4 + k4 * ipitchmod
          delayw    aRin + apj - afilt4

adum5     delayr    1
adel5     deltapi   idel5 + k5 * ipitchmod
          delayw    aLin + apj - afilt5

adum6     delayr    1
adel6     deltapi   idel6 + k6 * ipitchmod
          delayw    aRin + apj - afilt6

adum7     delayr    1
adel7     deltapi   idel7 + k7 * ipitchmod
          delayw    aLin + apj - afilt7

adum8     delayr    1
adel8     deltapi   idel8 + k8 * ipitchmod
          delayw    aRin + apj - afilt8

; 1st order lowpass filters in feedback
; loops of delay lines.

afilt1    tone      adel1 * igain, itone
afilt2    tone      adel2 * igain, itone
afilt3    tone      adel3 * igain, itone
afilt4    tone      adel4 * igain, itone
afilt5    tone      adel5 * igain, itone
afilt6    tone      adel6 * igain, itone
afilt7    tone      adel7 * igain, itone
afilt8    tone      adel8 * igain, itone

; The outputs of the delay lines are summed
; and sent to the stereo outputs. This could
; easily be modified for a 4 or 8-channel
; sound system.

aL        =         (afilt1 + afilt3 + afilt5 + afilt7)
aR        =         (afilt2 + afilt4 + afilt6 + afilt8)

aL        clip      aL, 1, 20000
aR        clip      aR, 1, 20000
          outs      aL/96376, aR/96376
          clear     ga1, ga2
          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
