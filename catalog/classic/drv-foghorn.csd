<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-foghorn.csd: Foghorn across the Bay
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Rory Walsh 2017

          instr     FOGHORN_SYNTH
kEnv      madsr     .05, 0, 1, .5
k1        linsegr   5, .05, 0, .5, 0.001
kFc       init      132  ; Carrier frequency, 50 to 300
kIndex    init      2    ; Modulation index, 0 to 8
aMod      oscil     (k1+kIndex)*kFc, kFc*(abs(jitter(.01, 1, 2))+2)
aOut2     oscili    kEnv, aMod+(kFc/2)
aOut1     oscili    kEnv, aMod+(kFc)
aMix1     =         aOut1+aOut2
aClip     clip      aMix1*10, .5, 1
aFlt1     butterbp  aMix1, 2000, 3000
aL, aR    reverbsc  aClip, aClip, .9, 200
aL        =         aL*kEnv
aR        =         aR*kEnv
          outs      ((aFlt1+aL)*.5)*.61, ((aFlt1+aR)*.5)*.61
          endin
</CsInstruments>
<CsScore>
i "FOGHORN_SYNTH" 0  2
i "FOGHORN_SYNTH" 5  3.5
i "FOGHORN_SYNTH" 12 2
e 18
</CsScore>
</CsoundSynthesizer>
