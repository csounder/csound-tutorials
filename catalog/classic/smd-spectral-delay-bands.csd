<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; smd-spectral-delay-bands.csd: Eleven Bands, Eleven Echoes
; Victor Lazzarini. From The Csound Catalog: Spectral Music Design, by Victor Lazzarini. Classic style.
; From the book Spectral Music Design by Victor Lazzarini (Oxford University Press): https://find.library.upenn.edu/catalog/9978022934003681

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999  ; the end
          event_i   "e", 0, 45
          endin

          instr     1
SFile     =         "fox.wav"
asig      =         diskin:a(SFile, 1, 0, 1)
fs1       =         pvsanal(asig, 2048, 256, 2048, 1)
gih, gkt  pvsbuffer fs1, filelen(SFile)
          endin

          instr     2
kmin      =         p5
kmax      =         p6
kdel      =         p4 + randi:k(p4, p7)
fsig      =         pvsbufread(gkt*kdel, gih, kmin, kmax)
          outall    pvsynth(fsig)*.8*linenr:k(1, .05, .3, .01)
          endin

idur      =         24
          schedule(1,0,idur)
imin      =         400
imax      =         800
icnt      =         0
          while icnt < 11 do
intv      =         2^(icnt/2)
          schedule(2,0,idur,1/(icnt+1),imin*intv,imax*intv,2/(icnt+1))
icnt      +=        1
          od
</CsInstruments>
<CsScore>
i 1999 0 45  ; stops after 45 seconds
</CsScore>
</CsoundSynthesizer>
