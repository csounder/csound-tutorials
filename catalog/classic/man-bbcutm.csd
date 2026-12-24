<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-bbcutm.csd: Beat Cutter
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; additions by Menno Knevel 2021

          instr     1  ; Play an audio file normally.

asource   soundin   "beats.wav"
          outs      asource*.85, asource*.85

          endin

          instr     2  ; Cut-up an audio file

ibps      =         4
isubdiv   =         8
ibarlength =         4
iphrasebars =         1
inumrepeats =         p4
asource   diskin2   "beats.wav", 1, 0, 1
a1        bbcutm    asource, ibps, isubdiv, ibarlength, iphrasebars, inumrepeats
          outs      a1*.85, a1*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 2
; repeats
i 2 3  8 2
i 2 12 8 6
e
</CsScore>
</CsoundSynthesizer>
