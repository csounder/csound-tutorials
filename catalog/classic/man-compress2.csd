<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-compress2.csd: Ducking
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                                           ; uncompressed signal

asig      diskin2   "beats.wav", 1, 0, 1
          outs      asig*.85, asig*.85
          endin

          instr     2                                           ; compressed signal.
; Use the "beats.wav" audio file and a mic
avoice    diskin2   "fox.wav", 1, 0, 1                          ; the live input
asig      diskin2   "beats.wav", 1, 0, 1

; duck the audio signal "beats.wav" with your voice.
kthresh   =         -90
kloknee   =         -50
khiknee   =         -30
kratio    =         3
katt      =         0.1
krel      =         .5
ilook     =         .02
asig      compress2 asig, avoice, kthresh, kloknee, khiknee, kratio, katt, krel, ilook ; voice-activated compressor
          outs      asig*.85, asig*.85

          endin
</CsInstruments>
<CsScore>
i 1 0 5

i 2 6 21

e
</CsScore>
</CsoundSynthesizer>
