<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mta-cheby-distorter.csd: Distortion, Harmonic by Harmonic
; Ben Ward. From The Csound Catalog: CsoundMeta: Worlds and Instruments. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; THE KNOBS
gkGain    init      1                        ; Gain, 0 to 1
gkDistort init      0                        ; Distortion amount, 0 to 1
gkFreq1   init      100                      ; Oscil frequency, 50 to 1000
gkAmp1    init      1                        ; Oscil amp, 0 to 1
gkCoeff0  init      0                        ; Coefficient 0, 0 to 1
gkCoeff1  init      0                        ; Coefficient 1, 0 to 1
gkCoeff2  init      0                        ; Coefficient 2, 0 to 1
gkCoeff3  init      0                        ; Coefficient 3, 0 to 1
gkCoeff4  init      0                        ; Coefficient 4, 0 to 1
gkCoeff5  init      0                        ; Coefficient 5, 0 to 1
; Initialize the global variables.

gisine    ftgen     1, 0.0, 1024, 9, 1, 1, 0
gishape   ftgen     2, 0.0, 256, 13, 1, 1, 0, 1
gishapeDist ftgen     3, 0.0, 256, 13, 1, 1, 0, 1

          instr     1
kGain     =         gkGain
kamount   =         gkDistort
kfreq     =         gkFreq1
kamp      =         gkAmp1

kco0      =         gkCoeff0
kco1      =         gkCoeff1
kco2      =         gkCoeff2
kco3      =         gkCoeff3
kco4      =         gkCoeff4
kco5      =         gkCoeff5

kupdate   changed   kco0, kco1, kco2, kco3, kco4, kco5

          if kupdate == 1 then

          if (active:k(nstrnum("UpdateWaveshape")) <= 0) then
          event     "i", "UpdateWaveshape", 0, 0.01, kco0, kco1, kco2, kco3, kco4, kco5
          endif

          endif

; kporttime      linseg      0, 0.001, 0.05               ; portamento time ramps up from zero for smoothing k-rate changes

kporttime =         .01

kamp      portk     kamp, kporttime
kamount   portk     kamount, kporttime
kfreq     portk     kfreq, kporttime

aAmp      =         a(kamp)
asin      poscil    aAmp, kfreq, gisine

a1        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_1   =         a1
a2        diskin2   "drumloop.aif", 1, 0, 1  ; THE LIVE INPUT
aOwnR_2   =         a2

adist1    distort   asin, kamount, 2
adist2    distort   asin, kamount, 2

kGain     portk     kGain, kporttime

aGain     =         a(kGain)

aout1     =         aGain * adist1
aout2     =         aGain * adist2

          outs      aout1*.85, aout2*.85
          endin

          instr     UpdateWaveshape

gishape   ftgen     2, 0.0, 256, 13, 1, 1, p4, p5, p6, p7, p8, p9

          endin
</CsInstruments>
<CsScore>
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
