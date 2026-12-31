<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-znoise.csd: Noise with One Pole
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kbeta     line      -0.9999, p3, 0.9999  ; change beta value between -1 to 1
asig      noise     .3, kbeta
asig      clip      asig, 2, .9          ; clip signal
          outs      asig*0.216, asig*0.216

          endin
</CsInstruments>
<CsScore>
i 1 0 10

e
</CsScore>
</CsoundSynthesizer>
