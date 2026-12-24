<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-vocal-parsing.csd: Vowels Here, Consonants There
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
ifftsize  =         2048
ioverlap  =         ifftsize / 4
iwinsize  =         ifftsize
iwinshape =         1                                           ; von-Hann window
ain       soundin   "sp_hellorcb.aif"
fftin     pvsanal   ain, ifftsize, ioverlap, iwinsize, iwinshape ; fft-analysis of the audio-signal
kcenter   pvscent   fftin                                       ; spectral center

iCentroidPitchedThresh =         1200.
iCentroidNoiseThresh =         3000.

          if kcenter != 0 then
kCentClip limit     kcenter, iCentroidPitchedThresh, iCentroidNoiseThresh
kCentScalar =         (kCentClip-iCentroidPitchedThresh)/(iCentroidNoiseThresh-iCentroidPitchedThresh)
kNoiseMix pow       kCentScalar, 2
kVoiceMix pow       (1-kCentScalar), 2
          endif

aNoiseMix interp    kNoiseMix
aVoiceMix interp    kVoiceMix

          outs      (ain*aNoiseMix)*.85, (ain*aVoiceMix)*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 18.411
</CsScore>
</CsoundSynthesizer>
