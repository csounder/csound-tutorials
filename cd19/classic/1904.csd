<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1904.csd: Band-Limited Pulse-Width Modulation
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; BAND-LIMITED PWM
iamp      =         .35               ; INTENDED MAX. AMPLITUDE
kenv      linen     1, .2,p3,.2       ; VOLUME ENVELOPE
kfreq     =         cpspch(p4)
ibound    =         sr/4              ; SET IT TO SR/2 FOR TRUE BL SQUARE WAVE
kratio    line      .01, p3, .99      ; FRACTIONAL WIDTH OF THE PULSE PART OF A CYCLE
apulse1   buzz      1, kfreq, ibound/kfreq, 1
; COMB FILTER TO GIVE PULSE WIDTH MODULATION
atemp     delayr    1/20
apulse2   deltapi   kratio/kfreq
          delayw    apulse1
avpw      =         apulse1 - apulse2
apwmdc    integ     avpw
apwm      =         apwmdc + kratio - .5
          outall    apwm*iamp*kenv
          endin
</CsInstruments>
<CsScore>
f1   0  65537 10 1 ; sine wave

; ins  strt  dur  pch
i 1    0     1.2  6.00
i 1    1.2   1.2  7.00
i 1    2.4   1.2  8.00
i 1    3.6   1.2  9.00
i 1    4.8   1.2  10.00
</CsScore>
</CsoundSynthesizer>
