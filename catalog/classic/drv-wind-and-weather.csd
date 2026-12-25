<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-wind-and-weather.csd: Wind and Weather
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.
          seed      0

; Written by Rory Walsh, 2016.

          instr     1
kGain     init      .5  ; gain, 0 to 1

aNoise    pinker

aLow      butterlp  aNoise, 100+randi:k(50, .5, 1)
aMid1     butterbp  aNoise, 200+randi:k(100, .2, 1), 100
aMid2     butterbp  aNoise, 800+randi:k(300, .4, 1), 400
aHigh     butterbp  aNoise, 2000+randi:k(500, .3, 1), 500

aLowL, aLowR pan2      aLow*1, random(0, 1)
aMid1L, aMid1R pan2      aMid1*.6, random(0, 1)
aMid2L, aMid2R pan2      aMid2*.15, random(0, 1)
aHighL, aHighR pan2      aHigh*.1, random(0, 1)

aLeft     =         aLowL+aMid1L+aMid2L+aHighL
aRight    =         aLowR+aMid1R+aMid2R+aHighR
          outs      (aLeft*kGain)*4, (aRight*kGain)*4

          endin
</CsInstruments>
<CsScore>
i 1 0 24
e
</CsScore>
</CsoundSynthesizer>
