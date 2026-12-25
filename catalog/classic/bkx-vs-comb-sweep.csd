<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-comb-sweep.csd: Virtual Sound: Hear the Teeth of a Comb
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; comb.orc
          instr     1
kfreq     line      10, p3, 10000
a1        oscili    .0305, kfreq, 1
acomb     comb      a1, .5, .001
          outall    acomb
          endin
</CsInstruments>
<CsScore>
; comb.sco
f 1 0 4096 10 1
i 1 0 5
</CsScore>
</CsoundSynthesizer>
