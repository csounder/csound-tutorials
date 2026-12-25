<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-tablemorphinglfo.csd: Table Morphing LFO
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gimorf    ftgen     1, 0, 3, -2, 3, 4, 5
gimres    ftgen     2, 0, 1024, 10, 1
giwav1    ftgen     3, 0, 1024, 10, 1
giwav2    ftgen     4, 0, 1024, 10, 1, 0, .333, 0, .2, 0, .143, 0, .111
giwav3    ftgen     5, 0, 1024, 10, 1, .5, .333, .25, .2, .167, .143, .125, .111, .1

gibpm     =         120
giwn      =         60 / gibpm * 4

          chn_k     "kLFOout", 2
          turnon    1
          instr     1999  ; the end
          event_i   "e", 0, 33
          endin

          instr     1

kswitch   init      0     ; switch

kfrq      init      2     ; Frequency, 0.01 to 200

kinterp   init      1     ; toggle 2, 0 to 1
          if kinterp == 1 then
kLFOout   oscili    1, kfrq, 2, 0
; kLFOout port kLFOout, 3
          else
kLFOout   oscil     1, kfrq, 2, 0
          endif

kplay     init      1     ; lfo Play
          chnset    kLFOout*kplay, "kLFOout"

          endin

; the wave of table 2 is a mixture of tables 3, 4 and 5
          instr     10
kftindex  init      0     ; Morph Index, 0 to 1
klf       lfo       .5, .13
          ftmorf    limit((kftindex*2) + 1 + klf*2, 0, 1.999), 1, 2
          endin

          turnon    10

          instr     3

          turnoff2  1, 0, 0

          endin

          instr     4

          turnon    1

          endin

; the LFO made audible: it moves the pitch and the filter of a tone
          instr     20
kl        chnget    "kLFOout"
as        vco2      .25, 220*2^(kl/4), 0
af        moogladder as, 1200*2^(kl*1.5), .4
          outs      af*5.6, af*5.6
          endin
</CsInstruments>
<CsScore>
i 1999 0 33  ; stops after 33 seconds
i 20   0 30
</CsScore>
</CsoundSynthesizer>
