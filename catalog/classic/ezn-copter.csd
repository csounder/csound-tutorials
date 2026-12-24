<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-copter.csd: Helicopter
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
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

          outs      aoutl*kamp, aoutr*kamp                   ; Output the result

          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1
f 2 0 1024 -7 2 256 2 128 8 256 8 128 20 256 2
f 3 0 1024 -7 30 256 10 128 8 256 6 128 2 256 1

;    Sta  Dur  Amp  FqcTab FcoDepth FcoPhase SepPhase Q  LP/HP BaseFco
i 10 0.0  20.0 .61  2      100      0        .25      5  0     100
i 10 15.0 20.0 .61  2      10       0        .45      30 0     200
i 10 30.0 10   .916 2      200      .5       .15      2  0     40
</CsScore>
</CsoundSynthesizer>
