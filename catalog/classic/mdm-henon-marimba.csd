<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-henon-marimba.csd: The Marimba of the Hénon Map
; John ffitch. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garvbL    init      0
garvbR    init      0

          instr     1                        ; MIDI version of Marimba from ffitch's Henon

ipitch    =         cpsmidinn(p4)
iamp      =         .5*p5/127
kcps      =         cpsmidinn(p4)

kvol      init      0.866142                 ; controller 21, 0 to 1
idur      =         2.64646                  ; controller 22, .1 to 5
ibuzsweep =         0.0350394                ; controller 23, .03 to .05
kflt1cf   init      170.866                  ; controller 24, 100 to 1000
kflt2cf   init      1255.91                  ; controller 25, 500 to 2000
kflt3cf   init      1366.14                  ; controller 26, 500 to 6000
kpan      =         0.503937                 ; controller 27, 0 to 1
kpan      port      kpan, .01
krvb      init      0.302362                 ; controller 28, 0 to .6

kenv      expsegr   .0001, .03, iamp, idur, .0001 ; ENV
kbuzsweep linseg    32, ibuzsweep, 3, .5, 2  ; Sweep for mallet hit

asig      gbuzz     kenv, kcps, kbuzsweep, 0, 5, 4

kfltswp1  linseg    rnd(500), rnd(ibuzsweep), rnd(10), .5, rnd(1)
kfltswp2  linseg    rnd(1000), rnd(ibuzsweep), rnd(20), .5, rnd(2)
afilt1    reson     asig, (kcps+kflt1cf)+kfltswp1, 50+rnd(100), 1
afilt2    reson     afilt1, (kcps+kflt2cf)+kfltswp2, 90+rnd(200), 1

kfltswp3  linseg    rnd(5000), rnd(ibuzsweep), rnd(30), .5, rnd(3)
afilt3    reson     asig, (kcps+kflt3cf)+kfltswp3, 150+rnd(300), 1

afiltmix  =         afilt2+(afilt3*.6)

aout      balance   afiltmix, asig

; apanL, apanR      pan2 aout*kvol, kpan  ; Controller Panning
apanL, apanR pan2      aout*kvol, rnd(1)     ; Random Panning

          outs      apanL*.7, apanR*.7

          vincr     garvbL, apanL*krvb
          vincr     garvbR, apanR*krvb

          endin

          instr     verb
          denorm    garvbL, garvbR
aL, aR    freeverb  garvbL, garvbR, 0.9, 0.35, sr, 0
          outs      aL*.7, aR*.7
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
