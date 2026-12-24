<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-harm-tweak.csd: Move Every Harmonic
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    HarmTweak, a, akiiiii
asig, kfund, ipartials, ispread, ifftsize, iamptab, ifreqtab xin
inumbins  =         ifftsize/2 + 1

ifreqin   ftgen     0, 0, inumbins, 2, 0
iampin    ftgen     0, 0, inumbins, 2, 0
ifreqout  ftgen     0, 0, inumbins, 2, 0
iampout   ftgen     0, 0, inumbins, 2, 0

fsig      pvsanal   asig, ifftsize, ifftsize/4, ifftsize*2, 1

ktrig     pvsftw    fsig, iampin, ifreqin

; only read bins when there is a frame available (i.e. when ktrig > 0)
          if ktrig > 0 then
; copy output tables to start
          tablecopy iampout, iampin
          tablecopy ifreqout, ifreqin

; the basic strategy is, for each harmonic frequency (kcurpartial * kfund),
; look through all the frequency bins to find bins which fall within the
; range given by (kcurpartial * kfund) +- ispread.

kcurpartial =         1
          while kcurpartial <= ipartials && kfund * kcurpartial + ispread < sr/2 && kfund > 20 do

; establish upper and lower frequency boundaries, then use those values to find matching bins
klow      =         kfund * kcurpartial - ispread
          if klow < 20 then
klow      =         20
          endif
khigh     =         kfund * kcurpartial + ispread      ; no upper boundary check because that should be handled
; by the "while" condition

kampscale table     kcurpartial-1, iamptab
kfreqscale table     kcurpartial-1, ifreqtab

kbin      =         0
          while kbin < inumbins do
kcuramp   table     kbin, iampin
kcurfreq  table     kbin, ifreqin

          if kcurfreq > klow && kcurfreq < khigh then
knewamp   =         kcuramp * kampscale
knewfreq  =         kcurfreq * kfreqscale
          tabw      knewamp, kbin, iampout
          tabw      knewfreq, kbin, ifreqout
          endif

kbin      =         kbin + 1
          od                                           ; while kbin < inumbins

kcurpartial =         kcurpartial + 1
          od                                           ; while kcurpartial < ipartials &&...

; write table values back to pv stream
          pvsftr    fsig, iampout, ifreqout
          endif                                        ; if ktrig > 0

aout      pvsynth   fsig

          xout      aout
          endop

          instr     1
ain       diskin2   "Viola.arco.ff.sulC.Db3.mono.wav"  ; source: University of Iowa Musical Instrument Samples project

ipartials =         p4
ispread   =         p5
iamptab   =         p6
ifreqtab  =         p7

kfund, kamp ptrack    ain, 1024

aout      HarmTweak ain, kfund, ipartials, ispread, 1024, iamptab, ifreqtab

          outs      aout*.87, aout*.87

          endin

          instr     2
; instrument 2 performs a "harmonic glissando", with even harmonics starting sharp and sliding downward to their natural state; odd harmonics start flat and slide upward.

ain       diskin2   "Viola.arco.ff.sulC.Db3.mono.wav"  ; source: University of Iowa Musical Instrument Samples project

ibend     =         p4                                 ; glissando range, from 1-ibend to 1+ibend

ipartials =         10
ispread   =         20
iamptab   ftgen     0, 0, -10, -2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1
ifreqtab  ftgen     0, 0, -10, -2, 0                   ; start with an empty table

kfund, kamp ptrack    ain, 1024

krise     linseg    1-ibend, p3 * 0.75, 1
kfall     linseg    1+ibend, p3 * 0.75, 1

; even harmonics (using odd indices because the table indices start from 0)
          tabw      kfall, 1, ifreqtab
          tabw      kfall, 3, ifreqtab
          tabw      kfall, 5, ifreqtab
          tabw      kfall, 7, ifreqtab
          tabw      kfall, 9, ifreqtab

; odd harmonics
          tabw      krise, 0, ifreqtab
          tabw      krise, 2, ifreqtab
          tabw      krise, 4, ifreqtab
          tabw      krise, 6, ifreqtab
          tabw      krise, 8, ifreqtab

aout      HarmTweak ain, kfund, ipartials, ispread, 1024, iamptab, ifreqtab

          outs      aout*.87, aout*.87

          endin
</CsInstruments>
<CsScore>
; amplitude tables
;               harm# 1   2   3   4   5   6   7   8   9   10
f 1 0 -10 -2 1 1 1 1 1 1 1 1 1 1
f 2 0 -10 -2 0 0 1 0 0 0 0 0 0 0
f 3 0 -10 -2 0.2 0.2 1 1 2 2 2 2.1 2.1 2.1

; frequency tables
;               harm# 1   2   3   4   5   6   7   8   9   10
f 10 0 -10 -2 1 1 1 1 1 1 1 1 1 1
f 11 0 -10 -2 1 1 1 1 0.96 1 1 1 1 1
f 12 0 -10 -2 1.02 1 1.02 1 1.02 1 1.02 1 1.02 1

;        partials  spread ampft freqft
i 1 0 3 10 20 1 10  ; original sound (unmodified)

i 1 3 3 10 20 2 10  ; 3rd harmonic isolated

i 1 6 3 10 20 3 10  ; upper harmonics boosted, first two
; harmonics attenuated

i 1 9 3 10 20 1 11  ; all harmonic amplitudes normal,
; but fifth harmonic flattened

i 1 12 3 10 20 1 12  ; odd harmonics sharpened

; Glissando instrument
; range
i 2 15 3 0.05  ; harmonic glissando, with even harmonics starting sharp
; and odd harmonics starting flat, then converging

i 2 18 3 0.25  ; a more extreme glissando

e
</CsScore>
</CsoundSynthesizer>
