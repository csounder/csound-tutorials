<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-genell.csd: Twenty-Four Partials in a Reverb
; Anders Genell. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

gitsize   init      16384
giwave    ftgen     1, 0, gitsize, 7, 0, gitsize/2, 1, 0, -1, gitsize/2, 0

; Generate three empty tables for adsynt...
gifrqs    ftgen     2, 0, 32, 7, 0, 32, 0
; ...for freqency
giamps    ftgen     3, 0, 32, 7, 0, 32, 0
; ...amplitude
giphas    ftgen     4, 0, 32, 7, 0, 32, 0
; and phase parameters

          instr     1

icnt      =         24

kfreqfund =         55

kindex    =         0
loop:
krndamp   init      0.01
kres      rand      krndamp, 2, 0, i(krndamp)
kfreqharmonic =         1 + kres
kphase    =         2
kampharmonic =         1

; Write amps to table for adsynt.
          tablew    kampharmonic, kindex, giamps

; Write freqs to table for adsynt.
          tablew    kfreqharmonic, kindex, gifrqs

; Write phase to table for adsynt
          tablew    kphase, kindex, giphas

kindex    =         kindex + 1

          if (kindex < icnt) then
          kgoto loop
          endif

abuzz     adsynt2   0.5, kfreqfund, giwave, gifrqs, giamps, icnt, giphas

alp       mvclpf3   abuzz, 200, 0.1

aenv      adsr      0.1, 0.0001, 1, 0.1

galp      =         alp*aenv

          endin

          instr     10
aoutL, aoutR reverbsc  galp/2, galp/2, 0.8, 500, sr, 0.5, 1
aoutL     dcblock   aoutL
aoutR     dcblock   aoutR
          outs      aoutL*3.2, aoutR*3.2

galp      =         0

          endin
</CsInstruments>
<CsScore>
i 1  0 10
i 10 0 20
e
</CsScore>
</CsoundSynthesizer>
