<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-filter-noise-keys.csd: Gated Noise around the Key
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
icf       =         cpsmidinn(p4)
ifc       =         sr/4                 ; HP CUTOFF DEFAULTS TO SR/4
iq        =         15                   ; Q OF FILTER, CAN'T BE ZERO
ibw       =         icf/iq
kgate     oscili    1, 16, 2, 0
kenv      oscili    1, 1, 3
kpan      oscili    .5, 1, 4
kpan      =         .5+kpan
anoise    rand      .312
asig      reson     anoise, icf, ibw, 2  ; BAND PASS
asig      atone     asig, ifc            ; HIGH PASS
asig      atone     asig, ifc            ; SHARPLY
asig      balance   asig, anoise
asig      =         asig*kgate*kenv      ; APPLY ENVELOPES AFTER BALANCE
aleft     =         a(sqrt(kpan))
aright    =         a(sqrt(1-kpan))

imax      =         1*p5/127
kgate     linenr    imax, 0, 1, .01
          outs      asig*aleft*kgate, asig*aright*kgate
          endin

          instr     2
icps      =         cpsmidinn(p4)

icps1     =         icps  * 1.649432     ; CNTR FREQ FOR BANK OF FLTS
icps2     =         icps1 * 1.649432
icps3     =         icps2 * 1.649432

arnd      rand      19.5                 ; WHITE NOISE
aflt1     reson     arnd, icps1, 500, 1  ; BANK O' FILTERS
aflt2     reson     aflt1, icps2, 500, 0
aflt3     reson     aflt2, icps3, 500, 0
kcf1      oscil1    0, icps, 8, 6        ; VARY THE CENTER FREQUENCY
kcfval    =         icps + kcf1
kbw1      oscil1    0, icps, 8, 6        ; AND THE BANDWIDTH
kbwval    =         icps + kbw1
aflt4     reson     aflt3, kcfval, kbwval, 0 ; OF THIS FILTER
abal      balance   aflt4, arnd
reset:
          timout    0, .05, contin       ; REPEAT SND EVERY .05 SECNDS
          reinit    reset
contin:
asig      envlpx    abal, 3/2, 3, 3/2, 7, 1, .01, .9
          rireturn

imax      =         1*p5/127
kgate     linenr    imax, .02, .5, .001

kpan      oscili    .5, .3, 4
kpan      =         .5+kpan
aleft     =         a(sqrt(kpan))
aright    =         a(sqrt(1-kpan))

          outs      asig*aleft*kgate, asig*aright*kgate
          endin
</CsInstruments>
<CsScore>
f 1 0 4096 10 1
f 2 0 512 7 0 64 1 16 0
f 3 0 513 5 .05 512 1
f 4 0 129 7 -1 129 1
f 5 0 129 7 1 129 -1
f 6 0 512 7 1 512 0
f 7 0 513 5 .001 128 .95 128 .7 257 1
f 8 0 512 5 .001 512 1
f 100 0 128 7 0 128 1

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 1 0   0.66 48 100
i 1 0.6 0.66 55 80
i 1 1.2 0.66 60 90
i 1 1.8 0.66 63 85
i 1 2.4 0.66 67 95
i 1 3   0.66 72 110
i 1 3.6 0.66 70 90
i 1 4.2 1.32 67 80
i 1 5.4 3    48 85
i 1 5.4 3    60 85
i 1 5.4 3    63 85
i 1 5.4 3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 2 8.8  0.66 48 100
i 2 9.4  0.66 55 80
i 2 10   0.66 60 90
i 2 10.6 0.66 63 85
i 2 11.2 0.66 67 95
i 2 11.8 0.66 72 110
i 2 12.4 0.66 70 90
i 2 13   1.32 67 80
i 2 14.2 3    48 85
i 2 14.2 3    60 85
i 2 14.2 3    63 85
i 2 14.2 3    67 85
</CsScore>
</CsoundSynthesizer>
