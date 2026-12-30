<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-spectral-room.csd: A Spectral Room
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.12.6_spectralverb

gasig1    init      0
gasig2    init      0

          instr     1

a1, a2    diskin2   "drums_loop.aif", 1, 0, 1

          outs      a1*.75, a2*.75

          vincr     gasig1, a1
          vincr     gasig2, a2

          endin

          instr     2  ; reverb

ksize     randomi   0, 1.5, 20
kfilt     randomi   100, (sr)/2, 10

aL, aR    reverbsc  gasig1, gasig2, ksize, kfilt

fftin1    pvsanal   aL, 1024, 256, 1024, 1
fftin2    pvsanal   aR, 1024, 256, 1024, 1

kblurdepth1 randomi   .1, .9, 2
kblurdepth2 randomi   .1, .9, 5

fftblur1  pvsblur   fftin1, kblurdepth1, 1
fftblur2  pvsblur   fftin2, kblurdepth2, 1

a1        pvsynth   fftblur1
a2        pvsynth   fftblur2

          outs      (a1*.8)*.75, (a2*.8)*.75

          clear     gasig1, gasig2

          endin
</CsInstruments>
<CsScore>
i 1 0 100
i 2 0 100
</CsScore>
</CsoundSynthesizer>
