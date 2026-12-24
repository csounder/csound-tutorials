<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-drummodel-drumfilter.csd: Sine and Noise Drum
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; BASIC DRUM FILE
; p3 = DURATION        p4 = AMPLITUDE
; p5 = PITCH IN PCH

          instr     1
k1        init      32
inibw     =         30
kbwchg    oscil1    0.0, 30, .2, 2
kbw       =         kbwchg + inibw
loop:
asnd      oscili    (p4*.2), cpspch(p5), 1
arnd      rand      p4, -1
afltr1    reson     arnd, cpspch(p5), kbw, 2
afltr2    reson     afltr1, 0, 100, 2
afltr     balance   afltr2, arnd

          if (k1 <= 0) kgoto resume
k1        =         k1 - 1
          kgoto loop
resume:
adrum     =         afltr + asnd
asig      envlpx    adrum, .1, .2, .1, 2, 1, .01
          outall    asig
          endin
</CsInstruments>
<CsScore>
; SINE WAVE
f 1 0.0 512 10 1
; LINEAR RISE
f 2 0.0 513 7 0 513 1
; LINEAR FALL
f 3 0.0 513 7 1 513 0
; EXPONENTIAL RISE
f 4 0.0 513 5 .001 513 1
; EXPONENTIAL RISE
f 5 0.0 513 5 1 513 .001
; INSTRUMENT CARDS
i 1 0.000 1.000 .854  5.11
i 1 0.001 0.998 .0854 6.11
e
</CsScore>
</CsoundSynthesizer>
