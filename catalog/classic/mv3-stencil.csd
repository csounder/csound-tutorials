<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mv3-stencil.csd: Hide the Quiet Parts
; Unknown author. From The Csound Catalog: Catalog 3.0: Models. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kgain     init      0.1  ; *** NON ZERO ***

fsrc      pvsdiskin "fox.pvx", 1, 1
fsig      pvsgain   fsrc, kgain
fres      pvstencil fsig, 1/kgain, 1, 1
aout      pvsynth   fres
          outall    aout

          endin
</CsInstruments>
<CsScore>
f 1 0 513 -7 0 256 0.2 256 0
i 1 0 2.5
e
</CsScore>
</CsoundSynthesizer>
