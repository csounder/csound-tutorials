<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; csm-volume.csd: COSMO: Volume
; Alex Hofmann and Bernt Isak Wærstad. From The Csound Catalog: COSMO: Csound On Stage Musical Operator. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    Volume, a, ak
ain, kVol0 xin
kVol      =         kVol0
kVol      expcurve  kVol, 30
kVol      port      kVol, 0.005
aOut      =         ain * kVol
          xout      aOut
          endop

          instr     1
kLevel    init      0.75                   ; Level, 0 to 1
ain       diskin2   "guitar.wav", 1, 0, 1  ; the live input
aout      Volume    ain, kLevel
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
i 1 0 12
e
</CsScore>
</CsoundSynthesizer>
