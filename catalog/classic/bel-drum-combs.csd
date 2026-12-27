<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bel-drum-combs.csd: Drums in Two Combs
; Russell Pinkston. From The Csound Catalog: Dr.B's Bela Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

ilpt      =         (p6 > 1 ? 1/cpspch(p6) : p6)  ; p6 is either lpt or pch

iscale    =         (p7 == 0 ? 1 : p7)            ; optional final scaling factor

asig1, asig2 diskin2   "808loop.wav", 1, 0, 1

asig1     =         asig1*p4                      ; initial gain factor

asig2     =         asig2*p4

asum      =         asig1+asig2                   ; mono mix for comb

acomb     comb      asum, p5, ilpt                ; p5 is reverb time

acomb     =         acomb*iscale                  ; final scaling

kenv      linen     1, .3, p3, .7                 ; overall envelope

asigl     =         asig1+acomb                   ; add in the effect

asigr     =         asig2+acomb

          outs      (asigl*kenv)*.34, (asigr*kenv)*.34

          endin
</CsInstruments>
<CsScore>
; Test score for the drumcomb instrument

; nn st dur igain irvt ilpt-or-pch iscale

i 1 0    6 .6 .9 8.07 .2
i 1 0    6 .6 .9 7.07 .2
i 1 0    6 .6 .9 6.07 .2
i 1 0    6 .6 .9 5.07 .2
i 1 6    6 .7 .9 8.07 .2
i 1 6.1  6 .7 .9 7.07 .2
i 1 6.12 6 .7 .9 6.07 .2
i 1 6.13 6 .7 .9 5.07 .2
e
</CsScore>
</CsoundSynthesizer>
