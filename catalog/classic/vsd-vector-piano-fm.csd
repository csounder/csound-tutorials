<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; vsd-vector-piano-fm.csd: Virtual Sound: A Piano Becomes FM
; Riccardo Bianchini and Alessandro Cipriani. From The Csound Catalog: Virtual Sound, by Bianchini and Cipriani. Classic style.
; From the book Virtual Sound by Bianchini and Cipriani (ConTempoNet): https://contemponet.com/titolo/virtual-sound/

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; vector.orc

          instr     1
k1        expseg    .001, .001, 20000, 1, 20000, 3, .001
a1        loscil    k1, 220, 1, 220
k2        expseg    .001, .5, .001, .5, 20000, 3, 20000, 3, .001
a2        foscili   1, 1, 440, 220, 3, 2
          outall    (a1+(a2*k2))/32768
          endin
</CsInstruments>
<CsScore>
; vector.sco
f 1 0 0 1 "virtualsound_piano.wav" 0 0 0
f 2 0 4097 10 1
; ins act dur
i 1 0 5
</CsScore>
</CsoundSynthesizer>
