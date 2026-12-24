<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; jean-harm-env.csd: Turn Every Harmonic Up or Down
; Jeanette C. From The Csound Catalog: Jeanette C. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          opcode    ApplyHarmEnv, 0, kiiiiiiii
kfund, ipartials, ispread, inumbins, iharmtab, iampin, ifreqin, iampout, ifreqout xin
; NOTE: ApplyHarmEnv does not actually change frequency bins, so ifreqout could arguably
; be left out entirely. However, I'm leaving it in for symmetry, and in case I want to allow
; frequency modifications in the future.

; copy output tables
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

kscale    table     kcurpartial-1, iharmtab

kbin      =         0
          while kbin < inumbins do
kcurfreq  table     kbin, ifreqin
kcuramp   table     kbin, iampin

          if kcurfreq > klow && kcurfreq < khigh then
knewamp   =         kcuramp * kscale
          tabw      knewamp, kbin, iampout
          endif

kbin      =         kbin + 1
          od                                           ; while kbin < inumbins

kcurpartial =         kcurpartial + 1
          od                                           ; while kcurpartial < ipartials &&...

          endop

          opcode    HarmEnv, a, akiiii
; wrapper for ApplyHarmEnv to handle the table allocation and other stuff
ain, kfund, ipartials, ispread, ifftsize, iharmtab xin
inumbins  =         ifftsize/2 + 1

ifreqin   ftgen     0, 0, inumbins, 2, 0
iampin    ftgen     0, 0, inumbins, 2, 0
ifreqout  ftgen     0, 0, inumbins, 2, 0
iampout   ftgen     0, 0, inumbins, 2, 0

fsig      pvsanal   ain, ifftsize, ifftsize/4, ifftsize*2, 1

ktrig     pvsftw    fsig, iampin, ifreqin

; only write bins when there is a frame available (i.e. when ktrig > 0)
          if ktrig > 0 then
          ApplyHarmEnv kfund, ipartials, ispread, inumbins, iharmtab, iampin, ifreqin, iampout, ifreqout

          pvsftr    fsig, iampout, ifreqout
          endif

aout      pvsynth   fsig

          xout      aout
          endop

          instr     1
ain       diskin2   "Viola.arco.ff.sulC.Db3.mono.wav"  ; source: University of Iowa Musical Instrument Samples project

ipartials =         p4
ispread   =         p5
iharmtab  =         p6

kfund, kamp ptrack    ain, 1024

aout      HarmEnv   ain, kfund, ipartials, ispread, 1024, iharmtab

          outs      aout, aout

          endin
</CsInstruments>
<CsScore>
;               harm# 1   2   3   4   5   6   7   8   9   10
f 1 0 -1 -2 1
f 2 0 -10 -2 8 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5 0.5
f 3 0 -10 -2 0.2 0.2 0.2 0.2 1.5 1.5 1.5 1.5 2.0 2.5
f 4 0 -10 -2 0 0 2 0 0 0 0 0 0 0
f 5 0 -10 -2 0 0 0 2 0 0 0 0 0 0
f 6 0 -10 -2 0 0 2 0 2 0 2 0 2 0
f 7 0 -10 -2 0 0 0 0 0 0.9 9.6 0 0 0

;        partials   spread  table
i 1 0 3.5 1  15 1  ; original sound (unmodified)
i 1 + 3.5 10 15 2  ; fundamental boosted, other harmonics
; suppressed
i 1 + 3.5 10 15 3  ; brightening higher harmonics
i 1 + 3.5 10 15 4  ; third harmonic only
i 1 + 3.5 10 15 5  ; fourth harmonic only
i 1 + 3.5 10 15 6  ; odd harmonics only, no fundamental
i 1 + 3.5 10 15 7  ; 6th-7th harmonics only,
; with volumes roughly equalized

e
</CsScore>
</CsoundSynthesizer>
