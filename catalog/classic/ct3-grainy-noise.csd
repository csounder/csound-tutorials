<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-grainy-noise.csd: Grainy Noise
; Hans Mikelson. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; Grainy Noise
; Hans Mikelson November 2011

; Noise
          instr     51

idur      =         p3                                          ; Duration
iamp      =         p4                                          ; Amplitude
ifqc      =         cpspch(p5)                                  ; Pitch to frequency
ipanr     =         sqrt(p6)                                    ; Pan right
ipanl     =         sqrt(1-p6)                                  ; Pan left
ignexp    =         p7                                          ; Gain Exponent
ipregn    =         p8                                          ; Pre Gain
ipstgn    =         p9                                          ; Post Gain

kamp      linseg    0, idur*.3, 1, idur*.4, 1, idur*.3, 0
anz       noise     1, 0                                        ; Make some noise
anz2      =         tanh((anz*1.27)^ignexp)*ipstgn

          outs      anz2*ipanl*kamp*iamp, anz2*iamp*ipanr*kamp  ; Amplify and output

          endin
</CsInstruments>
<CsScore>
; Wind Noise
; by Hans Mikelson November, 2011
f 1 0 65536 10 1

; Grainy NOise
;  Sta Dur Amp   Pitch Pan GainExp Pre Gain Post Gain
i 51 0.00  30 .305  8.00 0.5 1000 1.3  30
i 51 0.00  30 -.305 8.00 0.5 1000 1.3  30
i 51 6.80  24 .305  8.00 1.0 100  1.27 2
i 51 7.20  26 .305  8.00 0.0 100  1.27 2
i 51 12.00 10 .305  8.00 0.5 1    1    1
i 1  0     10
</CsScore>
</CsoundSynthesizer>
