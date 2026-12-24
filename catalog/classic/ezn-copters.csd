<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-copters.csd: Two Helicopters and an Echo
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Copter
; Coded by Hans Mikelson April 2001
          zakinit   50, 50                                   ; Initialize the zak system

; Copter
          instr     10

idur      =         p3                                       ; Duration
iamp      =         p4                                       ; Amplitude
irtab     =         p5                                       ; Rate table
ifcd      =         p6                                       ; Fco depth
iphf      =         p7                                       ; Fco phase
iphs      =         p8                                       ; Separation phase
iq        =         p9                                       ; Resonance
imode     =         p10                                      ; Low pass/High pass
ibf       =         p11                                      ; Base frequency
ioutchl   =         p12
ioutchr   =         p13

anz       pinkish   1

kamp      linseg    0, idur*.25, iamp, idur*.5, iamp, idur*.25, 0 ; Amp envelope

krt       oscili    1, 1/idur, irtab                         ; Controls modulation frequency
asin1l    oscili    1, krt, 1, .5+iphf                       ; Sine 1 is for filter Fco
asin2l    oscili    1, krt/2, 1                              ; Sine 2 is for amplitude modulation
arezl     rezzy     anz, (asin1l+1)*ifcd*krt+ibf, iq, imode  ; Make sine positive add base fqc
aoutl     =         arezl*asin2l*2                           ; Modulate amplitude

asin1r    oscili    1, krt, 1, .25+iphf                      ; Controls modulation frequency
asin2r    oscili    1, krt/2, 1, .25                         ; Sine 1 is for filter Fco
arezr     rezzy     anz, (asin1r+1)*ifcd*krt+ibf, iq, imode  ; Make sine positive add base fqc
aoutr     =         arezr*asin2r*2                           ; Modulate amplitude

          outs      (aoutl*kamp)/39961, (aoutr*kamp)/39961   ; Output the result

          zaw       aoutl, ioutchl
          zaw       aoutr, ioutchr

          endin

; Copter 2
          instr     11

idur      =         p3                                       ; Duration
iamp      =         p4                                       ; Amplitude
irtab     =         p5                                       ; Rate table
ifcd      =         p6                                       ; Fco depth
iphf      =         p7                                       ; Fco phase
iphs      =         p8                                       ; Separation phase
iq        =         p9                                       ; Resonance
imode     =         p10                                      ; Low pass/High pass
ibf       =         p11                                      ; Base frequency
ioutchl   =         p12
ioutchr   =         p13
iramp     =         p14                                      ; Fade in and out time
ihma      =         p15                                      ; Hum amplitude

anz       pinkish   1

kamp      linseg    0, idur*iramp, 1, idur*(1-2*iramp), 1, idur*iramp, 0 ; Amp envelope

krt       oscili    1, 1/idur, irtab                         ; Controls modulation frequency
asin1l    oscili    1, krt, 1, .5+iphf                       ; Sine 1 is for filter Fco
asin2l    oscili    1, krt/2, 1                              ; Sine 2 is for amplitude modulation
arezl     rezzy     anz, (asin1l+1)*ifcd*krt+ibf, iq, imode  ; Make sine positive add base fqc

asin3l    oscili    1, .01*krt, 1
ashpl     =         1-tanh((asin1l+asin3l*.8)*10)

aoutl     =         arezl*asin2l*ashpl                       ; Modulate amplitude
ahuml     buthp     (ashpl-1)*ihma, 20                       ; Take out DC

asin1r    oscili    1, krt, 1, .25+iphf                      ; Controls modulation frequency
asin2r    oscili    1, krt/2, 1, .25                         ; Sine 1 is for filter Fco
arezr     rezzy     anz, (asin1r+1)*ifcd*krt+ibf, iq, imode  ; Make sine positive add base fqc

asin3r    oscili    1, .01*krt, 1, iphf
ashpr     =         1-tanh((asin1r+asin3r*.8)*10)

aoutr     =         arezr*asin2r*ashpr                       ; Modulate amplitude
ahumr     buthp     (ashpr-1)*ihma, 20                       ; Take out DC

          outs      ((aoutl+ahumr)*kamp*iamp)/39961, ((aoutr+ahuml)*kamp*iamp)/39961 ; Output the result

          zaw       (aoutl+ahumr)*kamp, ioutchl
          zaw       (aoutr+ahuml)*kamp, ioutchr

          endin

; Simple Flanger
          instr     50

idur      =         p3                                       ; Duration
iamp      =         p4                                       ; Amplitude
idpth     =         p5                                       ; Depth
irate     =         p6                                       ; Rate
ifdbk     =         p7                                       ; Feedback
iphas     =         p8                                       ; L-R Phase difference
imin      =         .1                                       ; Minimum delay time
iinch     =         p9                                       ; Input channel

ioffst    =         imin + idpth                             ; Offset

aoutl     init      0                                        ; Need to initialize these
aoutr     init      0                                        ; for the feedback path.

kdclk     linseg    0, .002, 1, idur-.004, 1, .002, 0        ; Declick

; asig rand iamp  ; Just a simple random number

asig      zar       iinch                                    ; Read the input channel
asig      =         asig*iamp

alfol     oscil     idpth, irate, 1                          ; Left LFO
alfor     oscil     idpth, irate, 1, iphas                   ; Right LFO

adel      delay     asig, ioffst/1000                        ; Delay the original signal

adell     vdelay3   asig+aoutl*ifdbk, alfol+ioffst, ioffst*2 ; Delay left
adelr     vdelay3   asig+aoutr*ifdbk, alfor+ioffst, ioffst*2 ; Delay right

aoutl     =         adel + adell
aoutr     =         adel + adelr

          outs      (kdclk*adell*.5)/39961, (kdclk*adelr*.5)/39961 ; Generate the sound

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1
f 2 0 1024 -7 2 128 8 128 16 128 20 128 30 128 35 128 20 128 35 128 2
f 3 0 1024 -7 30 256 10 128 8 256 6 128 2 256 1

;    Sta Dur Amp   FqcTab FcoDpth FcoPhs SepPhs Q LP/HP BaseFco OutChL OutChR Ramp HumAmp
i 11 0.0 40  25000 2      50      0      .25    5 0     60      1      2      .05  .3
i 11 0.0 40  2500  2      50      0      .25    5 1     300     3      4      .05  .2

; Flanger
;    Sta Dur Amp   Depth Rate Fdback Phase InCh
i 50 0   40  -7000 1     .05  .7     .25   1
i 50 0   40  -7000 1     .05  .7     .25   2
i 50 0   40  -2500 1     .05  .6     .25   3
i 50 0   40  -2500 1     .05  .6     .25   4
</CsScore>
</CsoundSynthesizer>
