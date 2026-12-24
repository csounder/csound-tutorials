<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-framebuffer.csd: Frames, Windows, Overlap
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
isize     init      1024
ioverlaps init      4

asig      diskin2   "fox.wav", 1, 0, 1
kframe[]  framebuffer asig, isize
kwindowedFrame[] window    kframe, isize

aout      olabuffer kwindowedFrame, ioverlaps
aout      =         aout / 2

          outs      aout*.85, aout*.85
          endin
</CsInstruments>
<CsScore>
i 1 0 30
</CsScore>
</CsoundSynthesizer>
