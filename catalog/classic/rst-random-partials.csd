<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; rst-random-partials.csd: Four Random Waves on Two Axes
; Victor Lazzarini. From The Csound Catalog: Csoundy Days: Pieces, Effects and Experiments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; ;channels
          chn_k     "vert", 3
          chn_k     "horz", 3
          chn_k     "freq", 3
          chn_k     "amp", 3

gifn[ ]   init      4
ihar[ ]   init      40
ii        =         0
          while ii < 4 do
ik        =         1
          while ik < 40 do
irnd      =         abs(rnd31(1, 0, 0))
ihar[ik-1] =         irnd < 0.8 ? 0 : irnd/ik
ik        +=        1
          od
gifn[ii]  ftgen     0, 0, 8192, 10, ihar
ii        +=        1
          od
          instr     1999        ; the end
          event_i   "e", 0, 30
          endin

          instr     1
asig[]    init      4
kamp      init      0.2125      ; Amplitude, 0 to 1
kfreq     =         162.25      ; Frequency, 55 to 220
kh        init      0.51072961  ; Horizontal, 0 to 1
kv        init      0.41643059  ; Vertical, 0 to 1

kfreq     port      kfreq, 0.01

aph       phasor    kfreq
asig[0]   tablei    aph, gifn[0], 1
asig[1]   tablei    aph, gifn[1], 1
asig[2]   tablei    aph, gifn[2], 1
asig[3]   tablei    aph, gifn[3], 1
amix      =         (asig[0]*(1-kh) + asig[1]*kh)*(1-kv) +  (asig[2]*(1-kh) + asig[3]*kh)*kv

aenv      linenr    amix*kamp, 0.1, 0.1, 0.01

          outall    (aenv*kamp)*20
          endin

          schedule(1, 0, 10000)
</CsInstruments>
<CsScore>
i 1999 0 30  ; stops after 30 seconds
</CsScore>
</CsoundSynthesizer>
