<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2301.csd: A Noise Burst into a Reverb
; Eric Lyon. From The Csound Book, chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadrysig  init      0                         ; INITIALIZE GLOBAL VARIABLE

          instr     2301
kenv      linseg    0.27, .1, 0.03, p3-.1, 0  ; ENVELOPE
anoise    randi     kenv, sr/2, .5            ; CREATE NOISE BURST
gadrysig  =         gadrysig+anoise           ; ADD BURST TO GLOBAL VAR
          endin

          instr     2302
irevtime  =         p4
areverb   reverb    gadrysig, irevtime        ; REVERBERATE SIGNAL
          outall    areverb                   ; OUTPUT SIGNAL
gadrysig  =         0                         ; ZERO OUT GLOBAL VARIABLE
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur
i 2301  0     .15
; ins   strt  dur  time
i 2302  0     5.3  5
</CsScore>
</CsoundSynthesizer>
