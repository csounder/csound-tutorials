<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; syn-adsynt.csd: Ten Partials from Two Tables
; Unknown author. From The Csound Catalog: Catalog 3.0: Synthesis. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; adsynt.orc
; Initialize the global variables.

; Generate a sinewave table.
giwave    ftgen     1, 0, 1024, 10, 1
; Generate two empty tables for adsynt.
gifrqs    ftgen     2, 0, 32, 7, 0, 32, 0
; A table for freqency and amp parameters.
giamps    ftgen     3, 0, 32, 7, 0, 32, 0

; Generates parameters at init time
          instr     1
; Generate 10 voices.
icnt      =         10
; Init loop index.
index     =         0

; Loop only executed at init time.
loop:
; Define non-harmonic partials.
ifreq     pow       index + 1, 1.5
; Define amplitudes.
iamp      =         1 / (index+1)
; Write to tables.
          tableiw   ifreq, index, gifrqs
; Used by adsynt.
          tableiw   iamp, index, giamps

index     =         index + 1
; Do loop/
          if (index < icnt) igoto loop

asig      adsynt    5000, 150, giwave, gifrqs, giamps, icnt
          outall    asig/32768
          endin

; Generates parameters every k-cycle.
          instr     2
; Generate 10 voices.
icnt      =         10
; Reset loop index.
kindex    =         0

; Loop executed every k-cycle.
loop:
; Generate lfo for frequencies.
kspeed    pow       kindex + 1, 1.6
; Individual phase for each voice.
kphas     phasorbnk kspeed * 0.7, kindex, icnt
klfo      table     kphas, giwave, 1
; Arbitrary parameter twiddling...
kdepth    pow       1.4, kindex
kfreq     pow       kindex + 1, 1.5
kfreq     =         kfreq + klfo*0.006*kdepth

; Write freqs to table for adsynt.
          tablew    kfreq, kindex, gifrqs

; Generate lfo for amplitudes.
kspeed    pow       kindex + 1, 0.8
; Individual phase for each voice.
kphas     phasorbnk kspeed*0.13, kindex, icnt, 2
klfo      table     kphas, giwave, 1
; Arbitrary parameter twiddling...
kamp      pow       1 / (kindex + 1), 0.4
kamp      =         kamp * (0.3+0.35*(klfo+1))

; Write amps to table for adsynt.
          tablew    kamp, kindex, giamps

kindex    =         kindex + 1
; Do loop.
          if (kindex < icnt) kgoto loop

asig      adsynt    5000, 150, giwave, gifrqs, giamps, icnt
          outall    asig/32768
          endin

; adsynt.orc
</CsInstruments>
<CsScore>
; adsynt.sco
; Play Instrument #1 for 2.5 seconds.
i 1 0 2.5
; Play Instrument #2 for 2.5 seconds.
i 2 3 2.5
e
; adsynt.sco
</CsScore>
</CsoundSynthesizer>
