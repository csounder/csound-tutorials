<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-shaped-by-a-string.csd: A Moving Curve for Waveshaping
; Christopher Saunders. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     10

; ;CENTERING;;SCALING
gkcentr   init      0.1                                         ; Centering, 0 to 1

; ;;DAMPING;;SCALING
gkdamp    init      -0.05                                       ; Damping, -0.5 to 0

; ;Stereo;;Offset
gkstof    init      0

; ;;;FILTER
gkfco     init      4000                                        ; Cutoff, 200 to 12000
gkrez     init      0.2                                         ; Resonance, 0 to 0.9

gkmass    init      2                                           ; Mass, 1 to 10
gkstiff   init      0.1                                         ; Stiffness, 0 to 1

          endin

          instr     1

ain       =         0

irate     =         .007
; a0 scantable 1, 440, ipos, imass, istiff, idamp, ivel
          scanu     1, irate, 6, 2, 3, 4, 5, gkmass, gkstiff+.10, gkcentr, gkdamp, .1, .5, 0, 0, ain, 0, -1 ;
ain1      diskin2   "celloop1.wav", 1, 0, 1                     ; the sound that goes in
ain2      diskin2   "celloop1.wav", 1, 0, 1                     ; the sound that goes in

aIndx     =         ain1
aWavShp   table3    aIndx, 1, 1, 1

aWavShp   dcblock2  aWavShp
aWavShp   dcblock2  aWavShp
; aWavShp dcblock2 aWavShp
; aWavShp dcblock2 aWavShp

aWavShp   balance   aWavShp, ain1

; aWavShp butlp aWavShp, 1530
; aWavShp moogvcf2 aWavShp, gkfco, gkrez
aWavShp   moogladder aWavShp, gkfco, gkrez
aWavShp   clip      aWavShp, 0, 1

          outs      aWavShp, aWavShp

          endin
</CsInstruments>
<CsScore>
; F1 Initial condition
f 1 0 128 -7 -1 128 1

; F2 Masses
f 2 0 128 -7 2 128 2

f 22 0 128 -7 1 128 1

; F3;Spring matrices
f 3 0 16384 -23 "circularstring-128"

; F4;Centering force
f 4 0 128 -7 0 128 2

; F5 Damping
f 5 0 128 -7 0 128 1

; F6;Initial velocity
f 6 0 128 -7 .1 128 .1

; F7;Trajectories
f 7 0 128 -5 .001 128 128

; F8;Sine
f 8 0 8192 10 1

; TURNON

i 10 0 12
i 1  0 12
e
</CsScore>
</CsoundSynthesizer>
