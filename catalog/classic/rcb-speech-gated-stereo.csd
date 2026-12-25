<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rcb-speech-gated-stereo.csd: Two Gates, Left and Right
; Unknown author. From The Csound Catalog: Processing Studies. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
          setksmps  1
kdclick   linen     1, .1, p3, .1
kfreq1    expon     p6, p3, p7
kfreq2    expon     p7, p3, p6
klpl      loopseg   kfreq1, 0, 0, 0, 0.01, p4, 1, 0
klpr      loopseg   kfreq2, 0, 0, 0, 0.01, p4, 1, 0
asigl, asigr diskin    "hamlet-stereo.aif", 1
asigl     =         asigl*klpl
asigr     =         asigr*klpr
          outs      asigl*kdclick, asigr*kdclick
          endin
</CsInstruments>
<CsScore>
; ENTER BPM HERE!

; ENTER BEATS PER MEASURE HERE!

f 1 0 16384 10 1 1 1 1 1 1 1 0 0 0 0 0 0 1 1 1 1 1

i 1 0 4 1 440 6 0.75  ; 1 bar ofsixteenth to quarter notes

i 1 4 4 1 440 3 192  ; 1 bar ofsixteenth to quarter notes

i 1 8 4 1 440 6 768  ; 1 bar of eighth note triplets morphing to sixteenth trips

i 1 12 4 1 440 3 768  ; 1 bar ofsixteenth to quarter notes

i 1 16 4 1 440 3 1536  ; 1 bar ofsixteenth to quarter notes

i 1 20 4 1 440 3 3072  ; 1 bar ofsixteenth to quarter notes

i 1 24 4 1 440 3 6144  ; 1 bar ofsixteenth to quarter notes
</CsScore>
</CsoundSynthesizer>
