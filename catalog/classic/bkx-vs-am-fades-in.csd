<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-am-fades-in.csd: Virtual Sound: The Sidebands Appear
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; am2.orc

          instr     1
kenv      linseg    0, p3, .488         ; envelope curve, raising from 0 to 5000
amod      oscili    kenv, 1000, 1       ; determines a variation in the mod index
acar      oscili    .488+amod, 2000, 1  ; (index goes 0 to 1)
          outall    acar
          endin
</CsInstruments>
<CsScore>
; am2.sco
f 1 0 4096 10 1
i 1 0 4
</CsScore>
</CsoundSynthesizer>
