<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-band-limited-pwm.csd: Clean Pulse Width Modulation
; Josep M. Comajuncosas. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1              ; band limited PWM
          setksmps  1
; coded by Josep M Comajuncosas / janÂ«98-dec'02
ic        =         0.9992
ik        =         (1+ic)/2

iamp      =         .946           ; intended max. amplitude
kenv      linen     1, .2, p3, .2  ; volume envelope
kfreq     =         cpspch(p4)
ibound    =         sr/4           ; set it to sr/2 for true BL square wave
kratio    line      .01, p3, .99
apulse1   buzz      1, kfreq, ibound/kfreq, 1
atemp     delayr    1/20
apulse2   deltapi   kratio/kfreq
          delayw    apulse1
avpw      =         apulse1 - apulse2
aleaky    biquad    avpw, 1, 0, 0, 1, -ic, 0
apwmdc    biquad    aleaky, ik, -ik, 0, 1, -ic, 0
apwm      =         apwmdc + kratio - .5
          outall    .5*apwm*iamp*kenv
          endin
</CsInstruments>
<CsScore>
f 1 0 65537 10 1
i 1 0 2 6.00
i 1 2 2 7.00
i 1 4 2 8.00
i 1 6 2 9.00
i 1 8 2 10.00

i 1 10 30 7.00
e
</CsScore>
</CsoundSynthesizer>
