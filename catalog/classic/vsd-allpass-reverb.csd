<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-allpass-reverb.csd: Virtual Sound: Reverb from Allpass Filters
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

garev     init      0

          instr     1  ; plucked notes for the reverb
iamp      =         ampdb(p4)
a1        pluck     iamp, cpspch(p5), cpspch(p5), 0, 1
kenv      linen     1, .002, p3, .05
          outs ((a1*kenv*.5)/5851)*0.525, ((a1*kenv*.5)/5851)*0.525
garev     =         garev+a1*kenv*p6
          endin

          instr     99
; garev = input signal
; irevt=riverberation time

a1        alpass    garev, 5, .04996
a2        alpass    a1*.72, 5, .05465
a3        alpass    a2*.961, 5, .02418
aoutl     alpass    a3*.649, 5, .01785
aoutr     alpass    a3*.646, 5, .01795
          outs      (aoutl/5851)*0.525, (aoutr/5851)*0.525
garev     =         0
          endin
</CsInstruments>
<CsScore>
;    score written for this library
i 1  0.0   .25     78  8.00 .3
i 1  1.1   .25     78  8.04 .3
i 1  2.2   .25     78  8.07 .3
i 1  3.3   .25     78  9.00 .3
i 1  4.4   .25     78  7.09 .3
i 1  5.5   .25     78  8.05 .3
i 99 0     13
</CsScore>
</CsoundSynthesizer>
