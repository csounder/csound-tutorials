<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-cook-crossfade.csd: Crossfade at Audio Rate
; Steven Cook. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1   ; Crossfades between 2 inputs at audio or LFO rates

ilevl     =         p4  ; Output level
irate     =         p5  ; Rate
itabl     =         p6  ; Waveshape

ain1      diskin2   "sa_BT_Fast_Satellite.wav", 1, 0, 1
ain2      diskin2   "sa_Flavio_Arpeggio03.wav", 1, 0, 1

aosc      oscili    1, irate, itabl
aout      =         ain1*aosc + ain2*(1 - aosc)
          outall    (aout*ilevl)*.64

          endin
</CsInstruments>
<CsScore>
f 1 0 8193 10 1  ; GEN10/Sine
f 2 0 8193 7 0 8192 1  ; GEN7/Linear Ramp
f 3 0 8193 7 1 4080 1 16 0 4080 0 16 1  ; GEN7/Switcher

;   Strt  Leng Levl Rate Table
i 1 0.00  4    1.00 8.00 3
i 1 5.00  .    .    0.68 2
i 1 10.00 .    .    500  1
e
</CsScore>
</CsoundSynthesizer>
