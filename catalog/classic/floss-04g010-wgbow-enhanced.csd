<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-04g010-wgbow-enhanced.csd: Eight Bowed Strings and a Slow Hand
; Csound FLOSS Manual. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gisine    ftgen     0, 0, 4096, 10, 1

gaSend    init      0

          instr     1  ; wgbow instrument
kamp      =         0.1
kfreq     =         p4
kpres     =         0.2
krat      rspline   0.006, 0.988, 0.1, 0.4
kvibf     =         4.5
kvibamp   =         0
iminfreq  =         20
aSig      wgbow     kamp, kfreq, kpres, krat, kvibf, kvibamp, gisine, iminfreq
aSig      butlp     aSig, 2000
aSig      pareq     aSig, 80, 6, 0.707
          outs      (aSig*2.6)*0.596, (aSig*2.6)*0.596
gaSend    =         gaSend + aSig/3
          endin

          instr     2  ; reverb
aRvbL, aRvbR reverbsc  gaSend, gaSend, 0.9, 7000
          outs      (aRvbL*2.6)*0.596, (aRvbR*2.6)*0.596
          clear     gaSend
          endin
</CsInstruments>
<CsScore>
; instr. 1 (wgbow instrument)
; p4 = pitch (hertz)
; wgbow instrument
i 1 0 40 20
i 1 0 40 40
i 1 0 40 80
i 1 0 40 160
i 1 0 40 320
i 1 0 40 640
i 1 0 40 1280
i 1 0 40 2460
; reverb instrument
i 2 0 40
</CsScore>
</CsoundSynthesizer>
