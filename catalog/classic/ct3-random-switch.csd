<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-random-switch.csd: Notes that Replace Themselves
; Unknown author. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1999                  ; the end
          event_i   "e", 0, 30
          endin

          instr     1
ktrig     random    0, 1
          if ktrig > 0.99 then            ; if ktrig
kfreq     random    400, 800              ; calculate new frequency
          event     "i", 1, 0, -1, kfreq  ; turn on the next instance of i1
          turnoff                         ; and end this one
          endif
asin      oscils    0dbfs/10, p4, 0
aenv      linenr    asin, .01, .1, .01
          outall    aenv/331
          endin
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
i 1    0 -1 400
</CsScore>
</CsoundSynthesizer>
