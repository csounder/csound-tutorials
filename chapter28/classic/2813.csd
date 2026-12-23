<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2813.csd: VPVOC as a Filter
; Richard Karpen. From The Csound Book, chapter 28. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

           instr 2813       ; FILTERED SPECTRUM
ifreqscale =     1
ispecwp    =     0
iend       =     p4         ; p4 = DURATION OF INPUT SOUND
ispecfn    =     p5         ; p5 = SPECTRAL ENVELOPE
ktime      line  0, p3, iend
asig       vpvoc ktime, ifreqscale, "violin.pvx", ispecwp, ispecfn
           outall asig*p6
           endin
</CsInstruments>
<CsScore>
f2   0  512   5 1 512 .001          ; lowpass
f3   0  512   7 1 100 1 1 0 411 0   ; lowshelf
f4   0  512   5 .001 256 1 256 .001 ; bandpass, centered around bin 256
f5   0  512   9 .5 1 0              ; bandpass, a half-sine

; LOWPASS
; ins   strt  dur  srcdur  table  gain
i 2813  0     5    1       2      1.2

; LOWSHELF
; ins   strt  dur  srcdur  table  gain
i 2813  5.2   5    1       3      .93

; BANDPASS, EXPONENTIAL
; ins   strt  dur  srcdur  table  gain
i 2813  10.4  5    1       4      8.2

; BANDPASS, HALF-SINE
; ins   strt  dur  srcdur  table  gain
i 2813  15.6  5    1       5      5
</CsScore>
</CsoundSynthesizer>
