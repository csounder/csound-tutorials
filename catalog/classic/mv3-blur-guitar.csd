<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-blur-guitar.csd: Blur a Guitar
; Giorgio Zucco. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Esempio Cap.11.6_blur

          instr     1

; analisi e controllo pitch,velocitâ¡ di lettura
kamp      =         1
kspeed    randomi   .9, 2, 1
kpitch    randomi   .9, 1.1, 20
ifile     =         1

fsig      pvstanal  kspeed, kamp, kpitch, ifile

; blur
kblurtime transeg   0.1, p3*0.25, -2, .9, p3*0.75, 2, 0.1

fftblur   pvsblur   fsig, kblurtime, 1

; risintesi
aout      pvsynth   fftblur
          outs      aout, aout
          endin
</CsInstruments>
<CsScore>
f 1 0 0 1 "guitar.wav" 0 0 0

i 1 0 20
</CsScore>
</CsoundSynthesizer>
