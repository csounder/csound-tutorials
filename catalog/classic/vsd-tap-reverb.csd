<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-tap-reverb.csd: Virtual Sound: Reverb from One Delay Line
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

ga1       init      0

          instr     1                     ; plucked notes for the reverb
iamp      =         ampdbfs(p4)
a1        pluck     iamp, cpspch(p5), cpspch(p5), 0, 1
kenv      linen     1, .002, p3, .05
          outall    a1*kenv*.5
ga1       =         ga1+a1*kenv*p6
          endin

          instr     99
; the input signal is ga1
afeed     init      0                     ; init feedback variable
iloop     =         1
ar        delayr    .2                    ; delay line must be larger then the actual
; delay times in the deltapi below

ar1       deltapi   .063*iloop
ar2       deltapi   .071*iloop
ar3       deltapi   .107*iloop
ar4       deltapi   .129*iloop
          delayw    ga1+afeed
afeed     =         (ar1+ar2+ar3+ar4)*.2  ; sum up the reflected signals
; and feed them back to the delay
aout      =         ar+ar1+ar2+ar3+ar4
          outall    aout
ga1       =         0
          endin
</CsInstruments>
<CsScore>
;    score written for this library
i 1  0.0   .25     1.4 8.00 .3
i 1  1.1   .25     1.4 8.04 .3
i 1  2.2   .25     1.4 8.07 .3
i 1  3.3   .25     1.4 9.00 .3
i 1  4.4   .25     1.4 7.09 .3
i 1  5.5   .25     1.4 8.05 .3
i 99 0     10
</CsScore>
</CsoundSynthesizer>
