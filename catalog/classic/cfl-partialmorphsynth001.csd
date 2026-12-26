<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-partialmorphsynth001.csd: Partial Morph Synth
; Unknown author. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

giMndx    ftgen     1, 0, 32, -2, 0
giMres    ftgen     2, 0, 1024, 10, 1

          seed      0

; Worker builds a repeatable initial harmonic bank, ready before first MIDI block.
ii        =         0
          while ii<32 do
giTbl     ftgen     100+ii, 0, 1024, 10, 1, ii/31, (31-ii)*ii/480, ii*ii/961
          tableiw   100+ii, ii, giMndx
          ii+=1
          od
          turnon    13
          instr     1999  ; the end
          event_i   "e", 0, 11
          endin

          instr     13
kMtndx_   init      0     ; Modulation index, 0 to 30.99
kMtndx    =         kMtndx_
kMtndx    port      kMtndx, .1, -1
          ftmorf    kMtndx, giMndx, giMres
          endin

          instr     1
kamp      =         .5
ifrq      =         cpsmidinn(p4)
kfrq      =         ifrq
asig      oscili    kamp, kfrq, 2
          outs      asig*.45, asig*.45

          endin
</CsInstruments>
<CsScore>
i 1999 0 11  ; stops after 11 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85
</CsScore>
</CsoundSynthesizer>
