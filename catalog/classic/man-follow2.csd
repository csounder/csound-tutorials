<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; man-follow2.csd: Envelope Follower
; Csound Reference Manual. From The Csound Catalog: Csound Reference Manual. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

asig      soundin   "beats.wav"
          outs      (asig*.85)*0.442, (asig*.85)*0.442
          endin

          instr     2      ; using follow2

as        soundin   "beats.wav"
af        follow2   as, p4, p5
ar        rand      44100  ; noise
; "beats.wav" provides amplitude for noise
asig      balance   ar, af
          outs      (asig*.85)*0.442, (asig*.85)*0.442

          endin
</CsInstruments>
<CsScore>
i 1 0 2
i 2 2 2 0.001 0.01  ; quick attack & deacy
i 2 5 2 0.1   0.5  ; slow attack & deacy

e
</CsScore>
</CsoundSynthesizer>
