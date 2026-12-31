<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mcc-fractal-noise.csd: Fractal Noise
; Iain McCurdy. From The Csound Catalog: Iain McCurdy Collection. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

ginoise   ftgen     10, 0, 128, 10, 1
giFFT     ftgen     11, 0, 256, 10, 1

giFracScal ftgen     1, 0, -700, -27, 0, 1.1, 100, 1.1, 200, 1.1, 300, 0.42, 400, 0.08, 500, 0.008, 600, 0.001, 700, 0.0002
; white    white     pink     brown     black
giR       ftgen     2, 0, -700, -27, 0, 255, 200, 255, 300, 255, 400, 80, 700, 1
giG       ftgen     3, 0, -700, -27, 0, 255, 200, 255, 300, 130, 400, 40, 700, 1
giB       ftgen     4, 0, -700, -27, 0, 255, 200, 255, 300, 130, 400, 0, 700, 1

          instr     1
konoff    init      1    ; On
kamp      =         0.2  ; Amplitude, 0 to 2
kamp      port      kamp, 0.01
kbeta     =         0    ; Beta, -2 to 5
kbeta     port      kbeta, 0.1
kbeta     init      0
kwidth    =         0    ; Width, 0 to 0.05
kwidth    portk     kwidth, 0.05
kscal     table     (kbeta+2)/7, giFracScal, 1
aL        fractalnoise kscal*0.5*konoff, kbeta
          if kwidth>0.0001 then
aR        vdelay    aL, kwidth*1000, 100
          else
aR        =         aL
          endif
          outs ((aL*kamp)*7.7)*0.16, ((aR*kamp)*7.7)*0.16

kptr      init      0
          tabw      k(aL), kptr, 10
kptr      =         (kptr + 1) % 128

          if metro(16)==1 then
          if changed(kbeta)==1 then
kR        tab       (kbeta+2)/7, giR, 1
kG        tab       (kbeta+2)/7, giG, 1
kB        tab       (kbeta+2)/7, giB, 1
kR        init      255
kG        init      255
kB        init      255
Smsg      sprintfk  "colour(%d, %d, %d)", kR, kG, kB
          chnset    Smsg, "BackgroundColour"
          endif

          chnset    "tablenumbers(10)", "table"

          endif

kFlickOn  trigger   kbeta, 2, 0
kFlickOff trigger   kbeta, 2, 1
          if kFlickOn==1 then
          chnset    "fontcolour(255, 255, 255)", "label1"
          chnset    "fontcolour(255, 255, 255)", "label2"
          chnset    "fontcolour(255, 255, 255)", "label3"
          chnset    "fontcolour(255, 255, 255)", "label4"
          elseif kFlickOff==1 then
          chnset    "fontcolour(0, 0, 0)", "label1"
          chnset    "fontcolour(0, 0, 0)", "label2"
          chnset    "fontcolour(0, 0, 0)", "label3"
          chnset    "fontcolour(0, 0, 0)", "label4"
          endif

fsig      pvsanal   aL*3, 256, 64, 256, 1
kflag     pvsftw    fsig, 11
          if kflag==1 then
          chnset    "tablenumber(11)", "FFT"
          endif

          endin
</CsInstruments>
<CsScore>
i 1 0 36  ; instrument that reads in widget data
</CsScore>
</CsoundSynthesizer>
