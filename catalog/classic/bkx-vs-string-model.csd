<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-string-model.csd: Virtual Sound: Two Strings
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

          instr     3
ifrq      =         cpspch(p5)
idel1     =         1/ifrq
idel2     =         1/ifrq*p7
iamp      =         ampdbfs(p4)
afilt1    init      0
afilt2    init      0
ifeed     =         p6
kexc      linseg    1, .01, 0, p3-.01, 0
aexc      rand      kexc
asum      =         aexc +afilt1*ifeed+afilt2*ifeed
adel1     delay     asum, idel1
afilt1    tone      adel1, p8
adel2     delay     asum, idel2
afilt2    tone      adel2, p9
aout      =         (afilt1+afilt2)*iamp
aout      atone     aout, 30
          outall    aout
          endin
</CsInstruments>
<CsScore>
; phmod3.sco
; instrument 3: STROKEN PLATE
; ins act dur dB   pitch feed ratio fc1   fc2
i 3   0   3   -5.2 7     .5   1.02  18000 18000
i 3   +   .   .    7     .    1.07  .     .
i 3   +   .   .    7     .    1.11  .     .
i 3   +   .   .    7     .    1.17  .     .
i 3   +   .   .    7     .    1.27  .     .
i 3   +   .   .    7     .    1.47  .     .
i 3   +   .   .    7     .    1.77  .     .
i 3   +   .   .    7     .    1.87  .     .
i 3   +   .   .    7     .    2.17  .     .
</CsScore>
</CsoundSynthesizer>
