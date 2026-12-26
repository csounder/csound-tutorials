<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-phasorsyncsynth.csd: Phasor Sync Synth
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gisine    ftgen     1, 0, 4096, 10, 1

gkactive  init      0

          instr     1
; voice stealing
kpolyphony init      8     ; Polyphony, 1 to 18

          if active:i(1)>8 then
          turnoff
          endif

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

ksyncrate_ init      2.5   ; Sync: Rate, 1 to 64
ksyncrate =         ksyncrate_
kportenv  madsr     .01, 0, 1, .002
ksyncrate portk     ksyncrate, .08 * kportenv, 1

isatk     =         0.002  ; Sync: Attack, 0.002 to 8
isdcy     =         0.002  ; Sync: Decay, 0.002 to 8
issus     =         1      ; Sync: Sustain, 0 to 1
isrel     =         0.008  ; Sync: Release, 0 to 8
isEnvModeSel =         0   ; Sync: Envelope, 0 to 1

          if isEnvModeSel == 1 then
ksyncenv  adsr      isatk, isdcy, issus, isrel
          elseif isEnvModeSel == 0 then
ksyncenv  madsr     isatk, isdcy, issus, isrel
          endif

klfoamp   init      0.6    ; LFO: Amplitude, -63 to 63
klfofrq   init      0.4    ; LFO: Frequency, 0.01 to 20000
ilfoshp   =         0      ; LFO: Shape, 0 to 5
alfo      lfo       klfoamp, klfofrq, ilfoshp

async     =         (ksyncrate - 1) * ksyncenv + 1 + alfo

ivoices   =         3      ; Unison: Voices, 1 to 4
kdetune_  init      0.1    ; Unison: Detune, 0 to 1
kdetune   =         kdetune_
kdetune   =         kdetune * 0.03
kspread_  init      1      ; Unison: Spread, 0 to 1
kspread   =         kspread_
kspread   =         kspread * 0.5
itabsize  =         2048   ; Table size, 8 to 4096

          if ivoices == 1 then
aphase    phasor    kfrq
aphase    =         aphase * itabsize * async
atable    table     aphase, 1, 0, 0, 1
asig      =         atable * aamp
asigL     =         asig
asigR     =         asig

          elseif ivoices == 2 then
kfrq1     =         kfrq * (1 + kdetune)
kfrq2     =         kfrq * (1 - kdetune)
aphase1   phasor    kfrq1
aphase2   phasor    kfrq2
aphase1   =         aphase1 * itabsize * async
aphase2   =         aphase2 * itabsize * async
atable1   table     aphase1, 1, 0, 0, 1
atable2   table     aphase2, 1, 0, 0, 1
asig1     =         atable1 * aamp
asig2     =         atable2 * aamp
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)
asigL     =         asig1L + asig2L
asigR     =         asig1R + asig2R

          elseif ivoices == 3 then
kfrq1     =         kfrq * (1 + kdetune)
kfrq2     =         kfrq * (1 - kdetune)
aphase0   phasor    kfrq
aphase1   phasor    kfrq1
aphase2   phasor    kfrq2
aphase0   =         aphase0 * itabsize * async
aphase1   =         aphase1 * itabsize * async
aphase2   =         aphase2 * itabsize * async
atable0   table     aphase0, 1, 0, 0, 1
atable1   table     aphase1, 1, 0, 0, 1
atable2   table     aphase2, 1, 0, 0, 1
asig0     =         atable0 * aamp
asig1     =         atable1 * aamp
asig2     =         atable2 * aamp
asig1L    =         asig1 * (0.5 + kspread)
asig1R    =         asig1 * (0.5 - kspread)
asig2L    =         asig2 * (0.5 - kspread)
asig2R    =         asig2 * (0.5 + kspread)
asigL     =         asig0 + asig1L + asig2L
asigR     =         asig0 + asig1R + asig2R

          elseif ivoices == 4 then
kfrq1     =         kfrq * (1 + kdetune / 2)
kfrq2     =         kfrq * (1 - kdetune / 2)
kfrq3     =         kfrq * (1 + kdetune)
kfrq4     =         kfrq * (1 - kdetune)
aphase1   phasor    kfrq1
aphase2   phasor    kfrq2
aphase3   phasor    kfrq3
aphase4   phasor    kfrq4
aphase1   =         aphase1 * itabsize * async
aphase2   =         aphase2 * itabsize * async
aphase3   =         aphase3 * itabsize * async
aphase4   =         aphase4 * itabsize * async
atable1   table     aphase1, 1, 0, 0, 1
atable2   table     aphase2, 1, 0, 0, 1
atable3   table     aphase3, 1, 0, 0, 1
atable4   table     aphase4, 1, 0, 0, 1
asig1     =         atable1 * aamp
asig2     =         atable2 * aamp
asig3     =         atable3 * aamp
asig4     =         atable4 * aamp
asig1L    =         asig1 * (0.5 + kspread / 2)
asig1R    =         asig1 * (0.5 - kspread / 2)
asig2L    =         asig2 * (0.5 - kspread / 2)
asig2R    =         asig2 * (0.5 + kspread / 2)
asig3L    =         asig3 * (0.5 + kspread)
asig3R    =         asig3 * (0.5 - kspread)
asig4L    =         asig4 * (0.5 - kspread)
asig4R    =         asig4 * (0.5 + kspread)
asigL     =         asig1L + asig2L + asig3L + asig4L
asigR     =         asig1R + asig2R + asig3R + asig4R
          endif

kLPFfrq_  init      22000  ; Lowpass frequency, 200 to 22000
kLPFfrq   =         kLPFfrq_
kLPFfrq   tonek     kLPFfrq, 20
asigL     butlp     asigL, kLPFfrq
asigR     butlp     asigR, kLPFfrq

iDCswitch =         0      ; DC offset removal, 0 to 1
          if iDCswitch == 1 then
asigL     dcblock   asigL
asigR     dcblock   asigR
          endif

asigL     clip      asigL, 1, .95
asigR     clip      asigR, 1, .95
          outs      asigL, asigR

          endin
</CsInstruments>
<CsScore>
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
