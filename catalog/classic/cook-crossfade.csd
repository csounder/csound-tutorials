<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cook-crossfade.csd: Crossfade at Audio Rate
; Steven Cook. From The Csound Catalog: Cook Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; Crossfades between 2 inputs at audio or LFO rates

ilevl     =         p4  ; Output level
irate     =         p5  ; Rate
itabl     =         p6  ; Waveshape

ain1      soundin   "hamlet.aif"
ain2      soundin   "brahms.aif"
aosc      oscili    1, irate, itabl
aout      =         ain1*aosc + ain2*(1 - aosc)
          outall    aout*ilevl

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; Sine
f 2 0 8193 7 0 8192 1  ; Linear Ramp
f 3 0 8193 7 1 4080 1 16 0 4080 0 16 1  ; Switcher

;   Strt  Leng Levl Rate Table
i 1 0.00  4    1.00 8.00 3
i 1 5.00  .    .    0.68 2
i 1 10.00 .    .    500  1
e
</CsScore>
</CsoundSynthesizer>
