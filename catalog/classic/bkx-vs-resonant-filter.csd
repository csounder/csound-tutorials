<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; bkx-vs-resonant-filter.csd: Virtual Sound: Build a Resonant Filter
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; resfilt.orc

          instr     1
ifrq      =         p5             ; cutoff freq
ibw       =         ifrq/p6        ; calculates the bandwidth
; as a fraction of the cutoff frequency
kfrq      line      0, p3, 10000   ; control signal for the sweep
a1        oscili    p4, kfrq, 1    ; gliding sine wave
; filters
af1       butterlp  a1, ifrq*2     ; low-pass
af2       butterbp  a1, ifrq, ibw  ; band-passs
; sum of filtered signals
aout      =         (af1+af2)/2
          outall    aout
          endin
</CsInstruments>
<CsScore>
; resfilt.sco
f 1 0 4096 10 1
; in act dur amp  ifrq Q
i 1  0   5   .458 2000 1
i 1  +   .   .458 2000 2
i 1  +   .   .458 2000 4
i 1  +   .   .458 2000 8
</CsScore>
</CsoundSynthesizer>
