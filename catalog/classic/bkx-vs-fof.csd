<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-fof.csd: Virtual Sound: Move the Formant
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
iamp      =         p4
ifund     =         p5
iform     =         p6
; ar fof  xamp, xfund,xform,koct,kband,kris,kdur, kdec,iolaps,ifna, ifnb,itotdur
a1        fof       iamp, ifund, iform, 0, 40, .003, .02, .007, 5, 1, 2, p3
          outall    a1
          endin
</CsInstruments>
<CsScore>
; fof2.sco
f 1 0 4096 10 1
f 2 0 1024 19 .5 .5 270 .5
; in act dur amp  fund form
i 1  0   3   .458 200  650
i 1  +   3   .458 200  1300
i 1  +   3   .458 100  400
i 1  +   3   .458 100  1200
</CsScore>
</CsoundSynthesizer>
