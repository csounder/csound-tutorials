<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; flx-loudest-as-chord.csd: The Loudest Bands as a Chord
; Joachim Heintz. From The Csound Catalog: Csound FLOSS Manual, Newer Examples. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     LoudestBin
aSig      diskin    "fox.wav"
fSig      pvsanal   aSig, 1024, 256, 1024, 1
fTrace, kBins[] pvstrace  fSig, 1, 1
kAmp, kFreq pvsbin    fSig, kBins[0]
aLoudestBin poscil    port(kAmp, .01), kFreq
          outs      aLoudestBin*2.4, aLoudestBin*2.4
          endin
</CsInstruments>
<CsScore>
i "LoudestBin" 0 3
</CsScore>
</CsoundSynthesizer>
