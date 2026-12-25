<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-grains.csd: Virtual Sound: Clouds of Grain
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; grain2.orc

          instr     1
iamp      =         p4  ; amp
ipitch    =         p5  ; freq
idens     =         p6  ; density
iampoff   =         p7  ; p7=amp variation range
ifrqoff   =         p8  ; p8=freq variation range
igdur     =         p9  ; grain duration
; stereo = p10  ;(1=left, 0=right, .5=center)
igfn      =         1   ; igfn = grain envelope function
iwfn      =         2   ; iwfn = grain waveform function
imgdur    =         .5  ; imgdur = maximum grain duration
a1        grain     iamp, ipitch, idens, iampoff, ifrqoff, igdur, igfn, iwfn, imgdur
          outs      (a1*p10)/11703, (a1*(1-p10))/11703
          endin
</CsInstruments>
<CsScore>
; grain2.sco
f 1 0 4096 10 1
f 2 0 4096 19 1 .5 270 .5
; ins act dur amp   hz  dens ampoff frqoff dur st
i 1   0   5   10000 500 30   10000  200    .05 .5
</CsScore>
</CsoundSynthesizer>
