<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-bbcuts.csd: Beat Cutter in Stereo
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; Play an audio file

aleft, aright diskin2   "kickroll.wav", 1, 0
          outs      aleft, aright

          endin

          instr     2  ; Cut-up stereo audio file.

ibps      =         16
isubdiv   =         2
ibarlength =         2
iphrasebars =         1
inumrepeats =         8

aleft, aright diskin2   "kickroll.wav", 1, 0
aleft, aright bbcuts    aleft, aright, ibps, isubdiv, ibarlength, iphrasebars, inumrepeats
          outs      aleft, aright

          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 3 2
e
</CsScore>
</CsoundSynthesizer>
