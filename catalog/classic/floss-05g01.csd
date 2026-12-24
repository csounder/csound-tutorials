<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; floss-05g01.csd: Stretch It, Bend It
; Iain McCurdy. From The Csound Catalog: Csound FLOSS Manual. Classic style.

sr        =         44100
ksmps     =         16
nchnls    =         2
0dbfs     =         1

; example by Iain McCurdy

; waveforms used for granulation
giSound   ftgen     1, 0, 2097152, 1, "ClassicalGuitar.wav", 0, 0, 0

; window function - used as an amplitude envelope for each grain
; (first half of a sine wave)
giWFn     ftgen     2, 0, 16384, 9, 0.5, 1, 0

          instr     1
kamp      =         0.1
ktimewarp expon     p4, p3, p5
kresample line      p6, p3, p7
ifn1      =         giSound
ifn2      =         giWFn
ibeg      =         0
iwsize    =         3000
irandw    =         3000
ioverlap  =         50
itimemode =         0
aSigL, aSigR sndwarpst kamp, ktimewarp, kresample, ifn1, ibeg, iwsize, irandw, ioverlap, ifn2, itimemode
          outs      aSigL, aSigR
          endin
</CsInstruments>
<CsScore>
; p3 = stretch factor begin / pointer location begin
; p4 = stretch factor end / pointer location end
; p5 = resample begin (transposition)
; p6 = resample end (transposition)
; p7 = procedure description
; p8 = description string
; p1 p2   p3 p4 p5 p6    p7    p8
i 1  0    10 1  1  1     1
i 1  10.5 10 2  2  1     1
i 1  21   20 1  20 1     1
i 1  41.5 10 1  1  2     2
i 1  52   10 1  1  0.5   0.5
i 1  62.5 10 1  1  4     0.25
i 1  73   15 4  4  1     1
i 1  73   15 4  4  [3/2] [3/2] ""
i 1  73   15 4  4  3     3     ""
e
</CsScore>
</CsoundSynthesizer>
