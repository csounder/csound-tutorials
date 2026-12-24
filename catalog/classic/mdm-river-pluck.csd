<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-river-pluck.csd: River with Three Resonators
; Adam Boulanger, after Hans Mikelson. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          maxalloc  1, 6

garvb     init      0

          instr     1
iamp      =         0.75*p5/127
kcps      =         cpsmidinn(p4)
icps      =         cpsmidinn(p4)

kvol      init      0.866142  ; controller 21, 0 to 1
kcut1     init      109.055   ; controller 22, 50 to 800
kcut2     init      286.22    ; controller 23, 50 to 800
kcut3     init      651.339   ; controller 24, 440 to 880
kmodpt    init      0.662992  ; controller 25, 0.6 to 1.4
kmodfr    init      0.443622  ; controller 26, 0.02 to 5.4
krvb      init      0.251969  ; controller 27, 0 to 0.5

klfo      lfo       kmodpt, (rnd(.2)*kmodfr)+rnd(.09)
aplk      pluck     iamp, kcps+klfo, icps, 0, 1
asig      dcblock2  aplk
af1       reson     asig, kcut1+rnd(440), 80
af2       reson     asig, kcut2+rnd(222), 80
af3       reson     asig, kcut3+rnd(880), 80
abalnc    balance   af1 + af2 + af3, asig
afinal    linenr    abalnc, .01, .4, .5
adry      =         afinal * kvol
          outs      adry*.69, adry*.69
          vincr     garvb, adry * krvb
          endin

          instr     Reverb
irevtm    =         2.3
ihidif    =         0.2
          denorm    garvb
aout      reverb2   garvb, irevtm, ihidif
          outs      aout*.69, aout*.69
          clear     garvb
          endin
</CsInstruments>
<CsScore>
f 1 0 16384 10 1
i "Reverb" 0 14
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
