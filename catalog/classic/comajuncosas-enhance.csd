<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; comajuncosas-enhance.csd: Exciter
; Josep M. Comajuncosas. From The Csound Catalog: Comajuncosas Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; JOSEP M COMAJUNCOSAS
; CSOUND ACTIVIST
; gelida@lix.intercom.es

; ORC:

garev     init      0

          instr     1                       ; SPECTRALIZER, A PSYCHOACUSTIC EXCITER.
; 2ND AND 3RD HARM EQUALLY WEIGHTED (STOLEN FROM A WAVELAB PLUG-IN ;-) )

imaxamp   =         .211                    ; 1 MAX. IMAXAMP GIVES FULL EFFECT
ihpfreq   =         p6
idens     =         p5
imix      =         .3                      ; RETAIN 30% OF THE ORIGINAL SIGNAL
ifreq     =         cpspch(p4)
aenv      linen     1, .4, p3, .4*p3
asig      oscili    aenv, ifreq, 3          ; PUT HERE YOUR SIGNAL NORMALIZED

alpfilt   tone      asig, sr/6              ; KIND OF ANTI-ALIAS ...; <- IMPROVE THIS
atreble   butterhp  alpfilt, ihpfreq        ; DON´T AFFECT FREQS BELOW IHPFREQ;
; <-WOULD BE BETTER A ATONE?
anorm     balance   atreble, asig           ; restitute original power; <-is this the
; BEST WAY TO DO IT?

awsh      =         anorm*ftlen(2)/2*idens  ; IDENS FURTHER SCALES THE EFFECT
ahm       tablei    awsh, 2, 0, ftlen(2)/2  ; WAVESHAPE (SPLIT INTO 2 & 3RD
; HARM.)

aout      balance   (imix*asig + (1-imix)*ahm), asig * imaxamp ; <- WHAT HAPPENS
; WITH FINAL AMPLITUDE...?
          outall    .2*aout
garev     =         0
garev     =         garev + aout
          endin

          instr     2                       ; PHASE-MODULATOR, FROM CLM DOCS
; VERY SIMILAR TO INSTR 1. I´M NOT SURE WHERE THE PHASE MODULATION IS...

imaxamp   =         .211                    ; 1 MAX. IMAXAMP GIVES FULL EFFECT
ifreq     =         cpspch(p4)
imaxmod   =         p5                      ; KEEP THIS VALUE SMALL

aenv      linen     1, .4, p3, .4*p3
afmindx   =         imaxmod * aenv
asig      oscili    aenv, ifreq, 3          ; PUT HERE YOUR SIGNAL NORMALIZED

asin1     tablei    asig*ftlen(1)/2, 1, 0, ftlen(1)/2
amod      =         afmindx * asin1
asin2     tablei    (.25*asig + amod)*ftlen(1)/2, 1, 0, ftlen(1)/2
; AS LONG AS FN1 = SIN THE SIGNAL WILL BE ALIASED...

aout      balance   asin2, asig * imaxamp
          outall    .2*aout
garev     =         0
garev     =         garev + aout
          endin

          instr     3                       ; SOME REVERB
asig      reverb2   garev, 5, .8
          outall    .5 * asig

          endin
</CsInstruments>
<CsScore>
; SCO:

f 1 0 32769 10 1  ; A SINUNSOID
f 2 0 32769 13 1 1 0 0 0 1 0 1  ; SPLIT INTO 2ND AND 3RD HARM
f 3 0 8193 10 8 0 4 0 2 0 1  ; A SIMPLE WAVEFORM...

i 3 0.08 35
;   HERE BLADE RUNNER'S LEIT MOTIV...
i 1 0    4     9.00     .3   3000
i 1 3    2     9.02     .4   3000
i 1 4    5     8.09     .5   1000
i 1 8    6     8.07     .2   2000

i 2 15    4.5 9.00 .5
i 2 18.5  1.5 9.02 .6
i 2 19    4.5 9.05 .7
i 2 22.5  .8  9.04 .4
i 2 22.75 .8  9.02 .4
i 2 23    6   9.04 .4

e
</CsScore>
</CsoundSynthesizer>
