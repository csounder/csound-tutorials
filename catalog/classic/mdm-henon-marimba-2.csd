<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-henon-marimba-2.csd: The Henon Marimba, Longer
; John ffitch. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0

          instr     1                                 ; MIDI version of Marimba from ffitch's Henon

ipitch    =         cpsmidinn(p4)
iamp      =         .5*p5/127
kcps      =         cpsmidinn(p4)

kvol      init      0.866142                          ; controller 21, 0 to 1
idur      =         3.07323                           ; controller 22, .1 to 6
isweeptime =         0.03                             ; controller 23, .03 to .06
kflt1cf   init      553.543                           ; controller 24, 100 to 1000
kflt2cf   init      925.197                           ; controller 25, 500 to 5000
isweepend =         7.61417                           ; controller 26, 1 to 16
idev      =         0.57326                           ; controller 27, .012 to 1.2
krvb      init      0.86                              ; controller 28, 0 to .86

kenv      expsegr   .01, .03, iamp, idur, .01         ; ENV
ksweep    linseg    32, isweeptime, 3, .5, isweepend  ; Sweep for mallet hit
asig1     gbuzz     kenv, kcps/2, ksweep, 0, 32, 4
asig2     gbuzz     kenv, kcps/2+rnd(idev), ksweep, 0, 32, 4
afilt1    reson     asig1+asig2, kcps+kflt1cf, kcps+(50+rnd(100)), 1
afilt2    reson     afilt1, kcps+kflt2cf, 90+rnd(200), 1 ; bpfilts in series
aout      balance   afilt2, asig1

apanL, apanR pan2      aout*kvol, rnd(1)

          outs      apanL*.34, apanR*.34

          vincr     garvbL, apanL*krvb
          vincr     garvbR, apanR*krvb

          endin

          instr     verb
          denorm    garvbL, garvbR
aL, aR    freeverb  garvbL, garvbR, 0.9, 0.35, sr, 0
          outs      aL*.34, aR*.34
          clear     garvbL, garvbR
          endin
</CsInstruments>
<CsScore>
f 4 0 513 9 1 1 90  ; cosine

i "verb" 0 14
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
