<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-modulated-delays.csd: Settings in One Line
; Kseniia Vasileva. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

giEqTmp9  ftgen     1, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.08, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000 ; dummy table, didn't want to work from the first table

giEqTmp5  ftgen     2, 0, 64, -2, 5, 2, 440, 69, 1.00, 1.148, 1.319, 1.515, 1.741, 2.000
giEqTmp6  ftgen     3, 0, 64, -2, 6, 2, 440, 69, 1.00, 1.121, 1.259, 1.414, 1.586, 1.781, 2.000
giEqTmp7  ftgen     4, 0, 64, -2, 7, 2, 440, 69, 1.00, 1.103, 1.218, 1.345, 1.485, 1.640, 1.811, 2.000
giEqTmp8  ftgen     5, 0, 64, -2, 8, 2, 440, 69, 1.00, 1.090, 1.189, 1.296, 1.414, 1.542, 1.681, 1.834, 2.000
giEqTmp9  ftgen     6, 0, 64, -2, 9, 2, 450, 69, 1.00, 1.080, 1.166, 1.259, 1.360, 1.469, 1.587, 1.714, 1.851, 2.000
giEqTmp10 ftgen     7, 0, 64, -2, 10, 2, 440, 69, 1.00, 1.071, 1.148, 1.231, 1.319, 1.414, 1.515, 1.624, 1.741, 1.866, 2.000
giEqTmp11 ftgen     8, 0, 64, -2, 11, 2, 440, 69, 1.00, 1.064, 1.133, 1.207, 1.286, 1.369, 1.459, 1.554, 1.655, 1.762, 1.877, 2.000
githird   ftgen     9, 0, 64, -2, 18, 2, 440, 69, 1.00, 1.039, 1.080, 1.122, 1.166, 1.212, 1.259, 1.309, 1.360, 1.414, \
                      1.469, 1.527, 1.587, 1.649, 1.714, 1.781, 1.851, 1.924, 2.000
giquart   ftgen     10, 0, 64, -2, 24, 2, 440, 69, 1, 1.029, 1.059, 1.090, 1.122, 1.155, 1.189, 1.224, 1.259, 1.296, \
                      1.334, 1.373, 1.414, 1.455, 1.498, 1.542, 1.587, 1.633, 1.681, 1.731, 1.781, 1.834, 1.887, \
                      1.943, 2
gijust    ftgen     11, 0, 64, -2, 12, 2, 440, 69, 1, 16/15, 9/8, 6/5, 5/4, 4/3, 45/32, 3/2, 8/5, 5/3, 9/5, 15/8, 2
gipyth    ftgen     12, 0, 64, -2, 12, 2, 440, 69, 1, 256/243, 9/8, 32/27, 81/64, 4/3, 729/512, 3/2, 128/81, 27/16, 16/9, 243/128, 2
gicust    ftgen     13, 0, 64, -2, 12, 2, 440, 69, 1.00, 1.059, 1.122, 1.189, 1.260, 1.335, 1.414, 1.498, 1.588, 1.682, 1.782, 1.888, 2.000

gisine    ftgen     111, 0, 16384, 10, 1                    ; sine wave
gisaw     ftgen     112, 0, 16384, 10, 1, 0.5, 0.3, 0.25, 0.2, 0.167, 0.14, 0.125, .111 ; Sawtooth
gisquare  ftgen     113, 0, 16384, 10, 1, 0, 0.3, 0, 0.2, 0, 0.14, 0, .111 ; Square
gipulse   ftgen     114, 0, 16384, 10, 1, 1, 1, 1, 0.7, 0.5, 0.3, 0.1 ; Pulse

gistereo  ftgen     666, 0, 256, 21, 1, 1
gkactive  init      0
garvb     init      0

giwave    ftgen     20, 0, 512, 8, 0, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, rnd(2)-1, 512/16, \
                      rnd(2)-1, 512/16, 0

          instr     1

kAstr     init      1                                       ; Presets, 1 to 10: Boulanger | Davidson | Darling | Hruska | Cass | Baust | Daedalus | Houge | Leonard | Bierylo
          if(changed(kAstr)==1) then

          endif

kTun      init      1                                       ; Tuning, 1 to 12: 5-tone ET | 6-tone ET | 7-tone ET | 8-tone ET | 9-tone ET | 10-tone ET | 11-tone ET | Third-tone | Quarter-tone | Just Intonation | Pythagorean | Custom
          if(changed(kTun)==1) then

          endif

iatt      =         1.174                                   ; Envelope: Attack, 0.001 to 3
idec      =         3.219                                   ; Envelope: Decay, 0.001 to 2
isust     chnget    "sust"
irel      =         5                                       ; Envelope: Release, 0.001 to 3

ifiltatt  =         2.549                                   ; Filter: Attack, 0.001 to 3
ifiltdecay =         1.846                                  ; Filter: Decay, 0.001 to 2
ifiltsust =         6.97                                    ; Filtsust, 0.001 to 1
ifiltrel  =         2.67                                    ; Filtrel, 0.001 to 3

kvol1     init      0.05                                    ; Volume 1, 0 to 0.1
kvol2     init      0.05                                    ; Volume 2, 0 to 0.1
koct      init      1                                       ; Octave, 1 to 8

kfilt     init      5000                                    ; Filter: Lowpass, 50 to 7000

klfo      init      0                                       ; Pulse width speed, 0 to 7
kres      init      0.072                                   ; Filter: Resonance, 0 to 0.5
klfo2     init      0                                       ; LFO, 0.001 to 1

gkTuning  init      1                                       ; Tuning 2, 1 to 12: 5-tone ET | 6-tone ET | 7-tone ET | 8-tone ET | 9-tone ET | 10-tone ET | 11-tone ET | Third-tone | Quarter-tone | Just Intonation | Pythagorean | Custom
giwave    =         0                                       ; oscWave
kviba     init      0.481                                   ; Amount, 0 to 5
kvibf     init      1.297                                   ; Frequency, 0 to 10

gkpreset  init      1                                       ; Presets 2, 1 to 10: Boulanger | Davidson | Darling | Hruska | Cass | Baust | Daedalus | Houge | Leonard | Bierylo

gkStWidth init      0.107                                   ; Width, 0 to 0.2
gkStWidth init      0.01
gkStMix   init      0.476                                   ; Mix, 0 to 1

gkrvrb    init      1                                       ; Dry/wet, 0 to 1
gkrvrbsize init      0                                      ; Size, 0 to 1
gkhp      init      0.745                                   ; Filter: Highpass, 20 to 8000

kmod      init      2                                       ; Modulation, 0.001 to 2
kindex    init      30                                      ; Index, 0.001 to 20

khigh     init      1000                                    ; Filter: Highpass 2, 20 to 10000

kcentsC   init      0                                       ; Tune C, -100 to 100
kcentsCs  init      0                                       ; Tune C 2, -100 to 100
kcentsD   init      0                                       ; Tune D, -100 to 100
kcentsDs  init      0                                       ; Tune D 2, -100 to 100
kcentsE   init      0                                       ; Tune E, -100 to 100
kcentsF   init      0                                       ; Tune F, -100 to 100
kcentsFs  init      0                                       ; Tune F 2, -100 to 100
kcentsG   init      0                                       ; Tune G, -100 to 100
kcentsGs  init      0                                       ; Tune G 2, -100 to 100
kcentsA   init      0                                       ; Tune A, -100 to 100
kcentsAs  init      0                                       ; Tune A 2, -100 to 100
kcentsB   init      0                                       ; B, -100 to 100

imidi     =         cpsmidinn(p4)
inote     =         imidi % 12

kf        =         cent(kcentsC)
kf        =         cent(kcentsCs)
kf        =         cent(kcentsD)
kf        =         cent(kcentsDs)
kf        =         cent(kcentsE)
kf        =         cent(kcentsF)
kf        =         cent(kcentsFs)
kf        =         cent(kcentsG)
kf        =         cent(kcentsGs)
kf        =         cent(kcentsA)
kf        =         cent(kcentsAs)
kf        =         cent(kcentsB)

          if (inote == 0) then
kf        =         cent(kcentsC)
          elseif (inote == 1) then
kf        =         cent(kcentsCs)
          elseif (inote == 2) then
kf        =         cent(kcentsD)
          elseif (inote == 3) then
kf        =         cent(kcentsDs)
          elseif (inote == 4.000) then
kf        =         cent(kcentsE)
          elseif (inote == 5.000) then
kf        =         cent(kcentsF)
          elseif (inote == 6.000) then
kf        =         cent(kcentsFs)
          elseif (inote == 7.000) then
kf        =         cent(kcentsG)
          elseif (inote == 8.000) then
kf        =         cent(kcentsGs)
          elseif (inote == 9.000) then
kf        =         cent(kcentsA)
          elseif (inote == 10.000) then
kf        =         cent(kcentsAs)
          elseif (inote == 11.000) then
kf        =         cent(kcentsB)
          endif

          seed      0
icps      cpstuni   cpsmidinn(p4), i(gkTuning)+1
iamp      =         1*(p5/127*0dbfs)/127
kgate     madsr     iatt, idec, isust, irel
kgate2    madsr     iatt*1.5, idec, 0, irel/2
kfiltgate madsr     ifiltatt, ifiltdecay, ifiltsust, ifiltrel
kvib      vibr      kviba, kvibf, 111
krand     randh     .3, klfo

kfiltlfo  lfo       300, klfo2

ktype     init      0                                       ; Filter: Type

ain1      vco2      kgate, (icps*koct*kf)+kvib, 2, krand
ain2      vco2      kgate, ((icps+(icps*0.01))*koct*kf)+kvib, 2, krand ; PW osc
a1        =         (ain1+ain2)*kvol1
a11       moogladder2 a1, kfiltgate*kfilt+kfiltlfo+350, 0

ain3      foscil    kgate2, (icps*koct*kf), 2, kmod, kindex, 111

ain3      =         ain3*kvol2

kgateHP   madsr     .001, .01, .5, 1

a22       mvchpf    ain3, khigh

ain       =         (a11+a22)

iDlyTimL  table     imidi, gistereo                         ; Read a delay time value from a random table based on note played
iDlyTimR  table     imidi+128, gistereo                     ; Read a different delay time value from a random table based on note played
          if gkStWidth>0&&gkStMix>0 then                    ; If 'width' is above zero and 'mix' is above zero...
aL        vdelay    ain, iDlyTimL*gkStWidth*1000, 0.2*1000  ; ...left channel delay
aR        vdelay    ain, iDlyTimR*gkStWidth*1000, 0.2*1000  ; right channel delay
aL        ntrpol    ain, aL, gkStMix                        ; Mix delayed and dry signal
aR        ntrpol    ain, aR, gkStMix                        ;
          outs      (aL*iamp)*2.8, (aR*iamp)*2.8            ; Send to outputs

garvb     +=        (aL+aR)*gkrvrb
          else
          outs      (ain*iamp)*2.8, (ain*iamp)*2.8          ; Send to outputs
garvb     +=        (ain)*gkrvrb
          endif

          endin

          instr     2                                       ; Reverb
; ; nreverb
          denorm    garvb
arevR, arevL freeverb  garvb, garvb, gkrvrbsize, 0
          outs      arevR*2.8, arevL*2.8
          clear     garvb

          endin

          instr     10                                      ; Presets

ktrigpres changed   gkpreset
          if ktrigpres==1 then
          reinit    PRESET
PRESET:

; ;                 a       d      s       r    f: a     d      s    r       f1     f2     r      oct    pw  wv   va     vf    sw      sm
          if i(gkpreset)==1 then

          endif                                             ; dr b
          if i(gkpreset)==2 then

          endif                                             ; michelle

          if i(gkpreset)==3 then

          endif                                             ; brian

          if i(gkpreset)==4 then

          endif                                             ; baust

          rireturn
          endif

          endin
</CsInstruments>
<CsScore>
i 2  0 36
i 10 0 36
; i3 0 z
; i4 0 z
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
e
</CsScore>
</CsoundSynthesizer>
