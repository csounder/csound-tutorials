<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1903.csd: Band-Limited Triangle Wave
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; BAND-LIMITED TRIANGLE WAVE
iamp      =         .35               ; INTENDED MAX. AMPLITUDE
kenv      linen     1, .2,p3,.2       ; VOLUME ENVELOPE
kfreq     =         cpspch(p4)
kfreqn    =         kfreq/sr
ibound    =         sr/4              ; SET IT TO SR/2 FOR TRUE BL SQUARE WAVE
apulse1   buzz      1, kfreq, ibound/kfreq, 1
apulse2   buzz      1, kfreq, ibound/kfreq, 1, .5
apulse3   =         apulse1 - apulse2
asqrdc    integ     apulse3
asqr      =         asqrdc - .5
asqr      =         asqr*2*kfreqn/.25
atridc    tone      asqr,5            ; LEAKY INTEGRATOR
atri      atone     atridc, 5         ; THIS IS CONVENIENT TO REMOVE DC
          outall    atri*iamp*kenv*500 ; 500 IS EMPIRICAL AGAIN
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
