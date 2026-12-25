<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-am.csd: Virtual Sound: Amplitude Modulation
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
abimod    oscili    .443, 200, 1     ; abimod oscillates between 5000 and -5000
aunimod   =         abimod+.443      ; add an offset of 5000, to get a unipolar
; modulator (aunimod oscillates between 0
; and 10000)
acar      oscili    aunimod, 800, 1  ; carrier: amplitude is controlled with the
; unipolar oscillation
          outall    acar
          endin
</CsInstruments>
<CsScore>
; am.sco
f 1 0 4096 10 1
i 1 0 3
</CsScore>
</CsoundSynthesizer>
