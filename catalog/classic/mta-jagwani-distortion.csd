<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-jagwani-distortion.csd: mta-jagwani-distortion
; From The Csound Catalog: Internet Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkGain    init      0.7                      ; Gain, 0 to 1
gkPshapecps init      0                      ; PS modulation frequency, 0 to 30
gkPshapedepth init      0                    ; PS modulation depth, 0 to 1
gkPshapeamt init      1                      ; PS amount, 0 to 2
gkDistcps init      0                        ; Distortion: Frequency, 0 to 30
gkDistdepth init      0                      ; Distortion: Modulation depth, 0 to 1
gkDistamt init      0                        ; Distortion: Depth, 0 to 1
gkCutoff  init      4000                     ; Filter: Cutoff, 200 to 20000
gkResonance init      0                      ; Filter: Resonance, 0 to 1
gkFiltcps init      0                        ; Filter: Modulation frequency, 0 to 30
gkFilterdepth init      0                    ; Filter: Modulation depth, 0 to 1
gkMix     init      1                        ; Mix, 0 to 1
; Initialize the global variables.

          instr     1

gifn      ftgen     0, 0, 257, 9, .5, 1, 270, 1.5, .33, 90, 2.5, .2, 270, 3.5, .143, 90, 4.5, .111, 270

kGain     =         gkGain
kpshapecps =         gkPshapecps
kpshapedepth =         gkPshapedepth
kpshapeamt =         gkPshapeamt  // 0-10
kdistcps  =         gkDistcps
kdistdepth =         gkDistdepth
kdistamt  =         gkDistamt
kcutoff   =         gkCutoff
kres      =         gkResonance
kfiltcps  =         gkFiltcps
kfiltdepth =         gkFilterdepth
kmix      =         gkMix

a1        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_1   =         a1
a2        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_2   =         a2

kpshapelfo lfo       1, kpshapecps
kdistlfo  lfo       1, kdistcps
kfilterlfo lfo       1, kfiltcps

apshapel  powershape a1, kpshapeamt + (kpshapeamt * kpshapelfo * kpshapedepth)
adistl    distort   apshapel, kdistamt + (kdistamt * kdistlfo * kdistdepth), gifn
alpl      moogladder adistl, kcutoff + (kcutoff * kfilterlfo * kfiltdepth), kres
aclipl    clip      alpl, 0, 0.8
adcl      dcblock   aclipl
amixl     ntrpol    a1, adcl, kmix

apshaper  powershape a2, kpshapeamt + (kpshapeamt * kpshapelfo * kpshapedepth)
adistr    distort   apshaper, kdistamt + (kdistamt * kdistlfo * kdistdepth), gifn
alpr      moogladder adistr, kcutoff + (kcutoff * kfilterlfo * kfiltdepth), kres
aclipr    clip      alpr, 0, 0.8
adcr      dcblock   aclipr
amixr     ntrpol    a2, adcr, kmix

          outs      amixl*kGain, amixr*kGain
          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
