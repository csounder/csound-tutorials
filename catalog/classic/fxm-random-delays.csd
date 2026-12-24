<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-random-delays.csd: Spectral Delays by Chance
; Rory Walsh. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
igain     =         0.6

afdb1     init      0
afdb2     init      0
afdb3     init      0

; asig inch 1
asig      soundin   "sp_hellorcb.aif"

k1        phasor    0.5

kdel1     randi     1, 0.5, 0.2
kdel2     randi     1, 1, 0.4
kdel3     randi     1, 1.5, 0.5

fsig1     pvsanal   asig+afdb1, 1024, 512, 1024, 1
fsig2     pvsanal   asig+afdb2, 1024, 512, 1024, 1
fsig3     pvsanal   asig+afdb3, 1024, 512, 1024, 1

ibuf1, kt1 pvsbuffer fsig1, 2
ibuf2, kt1 pvsbuffer fsig2, 2
ibuf3, kt1 pvsbuffer fsig3, 2

khan1     init      ibuf1
khan2     init      ibuf2
khan3     init      ibuf3

fsb1      pvsbufread k1-kdel1, khan1, 0, 2500
fsb2      pvsbufread k1-kdel2, khan2, 2500, 7000
fsb3      pvsbufread k1-kdel3, khan3, 7000, 18000

aout1     pvsynth   fsb1
aout2     pvsynth   fsb2
aout3     pvsynth   fsb3

afdb1     =         (afdb1+aout1)*igain
afdb2     =         (afdb2+aout2)*igain
afdb3     =         (afdb3+aout3)*igain

aLeft     =         (afdb1*kdel1)+(afdb2*kdel2)+(afdb3*kdel3)
aRight    =         (afdb1*(1-kdel1))+(afdb2*(1-kdel2))+(afdb3*(1-kdel3))
          outs      aLeft*.81, aRight*.81

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
i 1 0 30
</CsScore>
</CsoundSynthesizer>
