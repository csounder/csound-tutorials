<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-mincer-shuffle.csd: Time in Random Pieces
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gifn      =         ftgen(0, 0, 10*sr, 7, 0, 0, 0)
          instr     1
asig      diskin2   "fox.wav", 1, 0, 1  ; diskin2:a("fox.wav",1,0,1)
iftd      =         ftlen(gifn)/sr
arp       =         line:a(0, iftd*p3, p3)
          tablew(asig,arp,gifn,1,0,1)
kt        =         timeinsts:k()%iftd
apos      =         randi(0, 2)
          outall    (mincer(apos+kt, 1, 1, gifn, 1))*.78
          endin

          instr     2
asig      diskin2   "fox.wav", 1, 0, 1  ; diskin2:a("fox.wav",1,0,1)
iftd      =         ftlen(gifn)/sr
arp       =         line:a(0, iftd*p3, p3)
          tablew(asig,arp,gifn,1,0,1)
          outall    (temposcal(.5, 1, 1, gifn, 1))*.78
          endin
</CsInstruments>
<CsScore>
i 1 0  11
i 2 11 11
e
</CsScore>
</CsoundSynthesizer>
