<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2303.csd: Wet and Dry
; Eric Lyon. From The Csound Book, chapter 23. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gadrysig  init      0  ; INITIALIZE GLOBAL VARIABLE

          instr     2303
iwetamt   =         p4
idryamt   =         1-p4
kenv      linseg    0.57, .1, 0.03, p3-.1, 0
anoise    randi     kenv, sr/2, .5
gadrysig  =         gadrysig + anoise*iwetamt
          outall    anoise*idryamt
          endin

          instr     2304
irevtime  =         p4
areverb   reverb    gadrysig, irevtime
          outall    areverb+gadrysig
gadrysig  =         0
          endin
</CsInstruments>
<CsScore>
; ins   strt  dur  wet
i 2303  0     .2   0
i 2303  2     .2   .1
i 2303  4     .2   .25
i 2303  6     .2   .5
; ins   strt  dur  rt60
i 2304  0     1.5  1.3
i 2304  2     1.5  1.3
i 2304  4     1.5  1.3
i 2304  6     1.5  1.3
</CsScore>
</CsoundSynthesizer>
