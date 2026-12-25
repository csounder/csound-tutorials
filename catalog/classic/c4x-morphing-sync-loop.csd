<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; c4x-morphing-sync-loop.csd: Loop with a Changing Grain
; Takahiko Tsuchiya. From The Csound Catalog: Csound for Live: More Devices. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gitabsize =         2^20
gibufL    ftgen     1, 0, 0, 1, "fox.wav", 0, 0, 1
gibufR    ftgen     2, 0, 0, 1, "fox.wav", 0, 0, 1

giMfTabSize =         8192
gimorf    ftgen     9, 0, 9, -2, 11, 12, 13, 14, 15, 16, 17, 18, 19
gimres    ftgen     10, 0, giMfTabSize, 10, 1
giwf1     ftgen     11, 0, giMfTabSize, 20, 1, 1
giwf2     ftgen     12, 0, giMfTabSize, 20, 2, 1
giwf3     ftgen     13, 0, giMfTabSize, 20, 3, 1
giwf4     ftgen     14, 0, giMfTabSize, 20, 4, 1
giwf5     ftgen     15, 0, giMfTabSize, 20, 5, 1
giwf6     ftgen     16, 0, giMfTabSize, 20, 6, 1, 1
giwf7     ftgen     17, 0, giMfTabSize, 20, 7, 1, 8
giwf8     ftgen     18, 0, giMfTabSize, 20, 8, 1
giwf9     ftgen     19, 0, giMfTabSize, 20, 9, 1

gibpm     =         120
gibtfrq   =         (gibpm / 60)

          instr     2
kwfmindex init      4                 ; Shape of the grains, 0 to 8
          ftmorf    kwfmindex, 9, 10
          endin

          instr     1
kampgain  init      0.7               ; Level, 0 to 1
; kampenv madsr .01, 0, 1, .02
kamp      =         kampgain          ; * kampenv

iolaps    init      2
iolaps    =         2
kgrsize   init      0.1
kgrsize   =         0.12              ; Size of a grain, 0.02 to 0.5
kgrsize   port      kgrsize, .15, -1  ; prevent exploding
kfreq     =         iolaps / kgrsize  ; frequency of grain generation, or density, in grains/sec.

ips       =         1 / iolaps

kts       =         0.5               ; Speed, 0.05 to 2
kts       portk     kts, .01, 1
kpitch    =         1                 ; Pitch, 0.25 to 4
kportTime init      0.1
kpitch    portk     kpitch, kportTime, -1

kprate    =         ips * kts

klstart   init      0
klend     init      2.6

istart    =         0
; istart = i(klend)

asigL     syncloop  kamp, kfreq, kpitch, kgrsize, kprate, klstart, klend, 1, 10, iolaps, istart
asigR     syncloop  kamp, kfreq, kpitch, kgrsize, kprate, klstart, klend, 2, 10, iolaps, istart

asigL     clip      asigL, 1, 1
asigR     clip      asigR, 1, 1

          outs      asigL, asigR

          endin
</CsInstruments>
<CsScore>
i 2 0 14
i 1 0 14
e
</CsScore>
</CsoundSynthesizer>
