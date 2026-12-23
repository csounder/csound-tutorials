<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 1907.csd: Pulse Width and Ramp as Control Signals
; Josep M. Comajuncosas. From The Csound Book, CD-ROM chapter 19. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

          instr     1                 ; PWM AND SAW-TO-RAMP MODULATION FOR CONTROL SIGNALS
iamp      =         .35
ilfoamp   =         .15
iamp      =         iamp - ilfoamp
; PITCH AND WAVE SHAPE CONTROL
klfofreq  linseg    3, .7*p3, 10, .3*p3, 5
kratio    line      .01, p3, .99
cycle:
ifrq      =         i(klfofreq)
idur      =         (ifrq>0 ? 1/ifrq : 1/3)
iratio    =         i(kratio)
irise     =         idur * iratio
          timout    0, idur, shape
          reinit    cycle
shape:
          if        p4==1 goto s2t    ; RAMP/SAW MOD.
          if        p4==2 goto vwp    ; PULSE WIDTH MOD.
s2t:
kshape    linseg    -1, irise, 1, idur-irise, -1 ; SAW OR TRIANGLE
          goto      contin
vwp:
kshape    linseg    1, irise, 1, 1/sr, -1, idur-irise, -1 ; VARIABLE WIDTH PULSE
          goto      contin
contin:
          rireturn
kamp      linen     iamp, .1, p3, .2  ; AMPLITUDE ENVELOPE
asig      oscili    kamp+kshape*ilfoamp, 110, 1
          outall    asig
          endin
</CsInstruments>
<CsScore>
f1   0  65537 10 1 ; sine wave

; RAMP TO SAWTOOTH
; ins  strt  dur  type
i 1    0     9    1

; PULSE WIDTH
; ins  strt  dur  type
i 1    9.5   9    2
</CsScore>
</CsoundSynthesizer>
