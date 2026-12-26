<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-tablemorphingsynth.csd: Table Morphing Synth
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

; the wave of table 2 is a mixture of tables 3, 4 and 5
          instr     1999   ; the end
          event_i   "e", 0, 8
          endin

          instr     10
kftindex  init      0      ; Morph index, 0 to 1
klf       lfo       .5, .13
          ftmorf    limit((kftindex*2) + 1 + klf*2, 0, 1.999), 1, 2
          endin

          turnon    10

          instr     1

kswitch   init      0      ; Switch

kgain_    init      -12    ; Amplitude: Gain, -96 to 0
kgain     =         kgain_
kgain     =         ampdbfs(kgain)
iampvel   =         1*p5/127
iatk      =         0.002  ; Amplitude: Attack, 0.002 to 8
idcy      =         0.002  ; Amplitude: Decay, 0.002 to 8
isus      =         1      ; Amplitude: Sustain, 0 to 1
irel      =         0.008  ; Amplitude: Release, 0.008 to 8
aampenv   madsr     iatk, idcy, isus, irel
aamp      =         kgain * aampenv * iampvel

ifrq      =         cpsmidinn(p4)
kpchbnd   init      0

ipbrng    =         2      ; Pitchbend range, 0 to 12
kfrq      =         ifrq * powoftwo(kpchbnd * ipbrng / 12)

ivoices   =         3      ; Voice: Layer, 1 to 4
kdetune_  init      0.1    ; Voice: Detune, 0 to 1
kdetune   =         kdetune_
kdetune   =         kdetune * 0.03
kspread_  init      1      ; Voice: Spread, 0 to 1
kspread   =         kspread_
kspread   =         kspread * 0.5

          if ivoices == 1 then
asig      oscil     aamp, kfrq, 2
asigL     =         asig * 0.75
asigR     =         asig * 0.75

          elseif ivoices == 2 then
kfrq1     =         kfrq * (1 + kdetune)
asig1     oscil     aamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)

kfrq2     =         kfrq * (1 - kdetune)
asig2     oscil     aamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)

asigL     =         asig1L + asig2L
asigR     =         asig1R + asig2R

          elseif ivoices == 3 then
asig0     oscil     aamp, kfrq, 2
asig0     =         asig0 * 0.5

kfrq1     =         kfrq * (1 + kdetune)
asig1     oscil     aamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)

kfrq2     =         kfrq * (1 - kdetune)
asig2     oscil     aamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)

asigL     =         asig0 + asig1L + asig2L
asigR     =         asig0 + asig1R + asig2R

          elseif ivoices == 4 then
kfrq1     =         kfrq * (1 + kdetune / 2)
asig1     oscil     aamp, kfrq1, 2
asig1L    =         asig1 * (0.5 + kspread / 2)
asig1R    =         asig1 * (0.5 - kspread / 2)

kfrq2     =         kfrq * (1 - kdetune / 2)
asig2     oscil     aamp, kfrq2, 2
asig2L    =         asig2 * (0.5 - kspread / 2)
asig2R    =         asig2 * (0.5 + kspread / 2)

kfrq3     =         kfrq * (1 + kdetune)
asig3     oscil     aamp, kfrq3, 2
asig3L    =         asig3 * (0.5 + kspread)
asig3R    =         asig3 * (0.5 - kspread)

kfrq4     =         kfrq * (1 - kdetune)
asig4     oscil     aamp, kfrq4, 2
asig4L    =         asig4 * (0.5 - kspread)
asig4R    =         asig4 * (0.5 + kspread)

asigL     =         asig1L + asig2L + asig3L + asig4L
asigR     =         asig1R + asig2R + asig3R + asig4R
          endif

kLPFfrq_  init      22000  ; Lowpass frequency, 200 to 22000
kLPFfrq   =         kLPFfrq_
kLPFfrq   port      kLPFfrq, .01, -1
asigL     butlp     asigL, kLPFfrq
asigR     butlp     asigR, kLPFfrq

asigL     clip      asigL, 1, .95
asigR     clip      asigR, 1, .95
          outs      asigL, asigR

          endin
</CsInstruments>
<CsScore>
i 1999 0 8  ; stops after 8 seconds
; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.57 48 100
i 1 0.6 0.57 55 80
i 1 1.2 0.57 60 90
i 1 1.8 0.57 63 85
i 1 2.4 0.57 67 95
i 1 3   0.57 72 110
i 1 3.6 0.57 70 90
i 1 4.2 1.14 67 80
</CsScore>
</CsoundSynthesizer>
