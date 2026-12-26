<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; cfl-phasedistortionsynth.csd: Phase Distortion Synth
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          seed      0

gisine    ftgen     1, 0, 4096, 10, 1

gkactive  init      0

          instr     1
; voice stealing
kpolyphony init      8     ; Polyphony, 1 to 18

          if active:i(1)>8 then
          turnoff
          endif

ktabsize  init      4096   ; Table size, 8 to 4096
ipdtype   =         0      ; PD type, 0 to 1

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

kpdamt_   init      -0.5   ; Phase distortion, -1 to 1
kpdamt    =         kpdamt_
kpdamt    port      kpdamt, .01
kLFOamt   init      0.3    ; LFO: Amount, -2 to 2
kLFOfrq   init      0.4    ; LFO: Frequency, 0.01 to 20000
iLFOshp   =         0      ; LFO: Shape, 0 to 5
klfo      lfo       kLFOamt, kLFOfrq, iLFOshp
kpdamt    =         kpdamt + klfo

ivoices   =         3      ; Voices, 1 to 4
kdetune_  init      0.1    ; Detune, 0 to 1
kdetune   =         kdetune_
kdetune   =         kdetune * 0.03
kspread_  init      1      ; Spread, 0 to 1
kspread   =         kspread_
kspread   =         kspread * 0.5

          if ivoices == 1 then
aphase    phasor    kfrq
aphase    =         aphase * ktabsize
          if ipdtype == 1 then
apd       pdhalf    aphase, kpdamt
          else
apd       pdhalfy   aphase, kpdamt
          endif
asig      tablekt   apd, 1
asigL     =         asig * aamp
asigR     =         asig * aamp

          elseif ivoices == 2 then
kfrq1     =         kfrq * (1 + kdetune)
kfrq2     =         kfrq * (1 - kdetune)
aphase1   phasor    kfrq1
aphase2   phasor    kfrq2
aphase1   =         aphase1 * ktabsize
aphase2   =         aphase2 * ktabsize
          if ipdtype == 1 then
apd1      pdhalf    aphase1, kpdamt
apd2      pdhalf    aphase2, kpdamt
          else
apd1      pdhalfy   aphase1, kpdamt
apd2      pdhalfy   aphase2, kpdamt
          endif
asig1     tablekt   apd1, 1
asig2     tablekt   apd2, 1
asig1     =         asig1 * aamp
asig2     =         asig2 * aamp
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
aphase0   =         aphase0 * ktabsize
aphase1   =         aphase1 * ktabsize
aphase2   =         aphase2 * ktabsize
          if ipdtype == 1 then
apd0      pdhalf    aphase0, kpdamt
apd1      pdhalf    aphase1, kpdamt
apd2      pdhalf    aphase2, kpdamt
          else
apd0      pdhalfy   aphase0, kpdamt
apd1      pdhalfy   aphase1, kpdamt
apd2      pdhalfy   aphase2, kpdamt
          endif
asig0     tablekt   apd0, 1
asig1     tablekt   apd1, 1
asig2     tablekt   apd2, 1
asig0     =         asig0 * aamp * 0.5
asig1     =         asig1 * aamp
asig2     =         asig2 * aamp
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
aphase1   =         aphase1 * ktabsize
aphase2   =         aphase2 * ktabsize
aphase3   =         aphase3 * ktabsize
aphase4   =         aphase4 * ktabsize
          if ipdtype == 1 then
apd1      pdhalf    aphase1, kpdamt
apd2      pdhalf    aphase2, kpdamt
apd3      pdhalf    aphase3, kpdamt
apd4      pdhalf    aphase4, kpdamt
          else
apd1      pdhalfy   aphase1, kpdamt
apd2      pdhalfy   aphase2, kpdamt
apd3      pdhalfy   aphase3, kpdamt
apd4      pdhalfy   aphase4, kpdamt
          endif
asig1     tablekt   apd1, 1
asig2     tablekt   apd2, 1
asig3     tablekt   apd3, 1
asig4     tablekt   apd4, 1
asig1     =         asig1 * aamp
asig2     =         asig2 * aamp
asig3     =         asig3 * aamp
asig4     =         asig4 * aamp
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
kLPFfrq   portk     kLPFfrq, .01, -1
asigL     butlp     asigL, kLPFfrq
asigR     butlp     asigR, kLPFfrq

iDCswitch =         0      ; D cremoval, 0 to 1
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
