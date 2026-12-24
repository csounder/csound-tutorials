<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-grains-in-steps.csd: Granular Synthesis in Steps
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         1
nchnls    =         2
0dbfs     =         1

; Granular Synthesis Instruments
; Coded by Hans Mikelson February 2000

; Simple Granular Synthesis Instrument
          instr     1

idur      =         p3                 ; Duration
iamp      =         p4                 ; Amplitude
ifqc      =         cpspch(p5)         ; Pitch to frequency
iaoff     =         p6                 ; Amplitude offset
ipoff     =         p7                 ; Pitch offset
idens     =         p8                 ; Density
ifn       =         p9                 ; Function
iri       =         p10                ; Fade in time
iro       =         p11                ; Fade out time
igdtab    =         p12                ; Grain duration table
iwnd      =         2                  ; Window function
imxgdur   =         1                  ; Maximum grain duration

; Amplitude envelope for fading in and out
kamp      linseg    0, iri*idur, 1, (1-iri-iro)*idur, 1, iro*idur, 0

; Grain envelope
kgrn      oscil     1, 1/idur, igdtab  ; Grain density envelope
kpoff     oscil     ifqc, 1/idur, ipoff ; Pitch variation envelope

; Amp, Pitch, Density, AmpOff, PitchOff, GrainDur,  Fn, Window, ImgDur, [Grnd]
agrnl     grain     iamp, ifqc, idens, iaoff, kpoff, kgrn, ifn, iwnd, imxgdur
agrnr     grain     iamp, ifqc, idens, iaoff, kpoff, kgrn, ifn, iwnd, imxgdur

aoutl     =         agrnl*kamp         ; Scale and output the left
aoutr     =         agrnr*kamp         ; and right signals
          outs      aoutl, aoutr       ; Output the result

          endin

; Granular Synthesis Instrument 2
          instr     2

idur      =         p3                 ; Duration
iamp      =         p4                 ; Amplitude
iptch     =         p5                 ; Pitch
iaoff     =         p6                 ; Amplitude offset
ipoff     =         p7                 ; Pitch offset
idens     =         p8                 ; Density
ifn       =         p9                 ; Waveform
iri       =         p10                ; Fade in time
iro       =         p11                ; Fade out time
igdtab    =         p12                ; Grain duration table
iwnd      =         2                  ; Grain window function
imxgdur   =         1                  ; Maximum grain duration

; Amplitude envelope to fade in and out
kamp      linseg    0, iri*idur, 1, (1-iri-iro)*idur, 1, iro*idur, 0

kgrn      oscil     1, 1/idur, igdtab  ; Grain duration envelope
kpoff     oscil     iptch, 1/idur, ipoff ; Pitch offset envelope
i1        =         sr/ftlen(ifn)      ; scaling to reflect sample rate and table length

; Amp, Pitch,     Density, AmpOff, PitchOff, GrainDur, Fn,  Window, ImgDur, [Grnd]
agrnl     grain     iamp, iptch*i1, idens, iaoff, kpoff, kgrn, ifn, iwnd, imxgdur
agrnr     grain     iamp, iptch*i1, idens, iaoff, kpoff, kgrn, ifn, iwnd, imxgdur

aoutl     =         agrnl*kamp         ; Scale left and right channels and output.
aoutr     =         agrnr*kamp
          outs      aoutl, aoutr

          endin
</CsInstruments>
<CsScore>
; Granular Synthesis Instruments
; Coded by Hans Mikelson February 2000
f 1 0 65536 10 1  ; Sine wave
f 2 0 65536 20 2  ; Hanning envelope
f 3 0 65536 10 1 .1 .2 .4 .1  ; Waveform 1
f 4 0 65536 10 1 0 .1 .1  ; Waveform 2
f 5 0 65536 10 1 0 0 0 1  ; Waveform 3
f 6 0 262144 1 "limit.wav" 0 0 0  ; 204164 samples

f 10 0 1024 -7 1 512 .5 512 .1
f 11 0 1024 -7 .1 512 .2 512 .1
f 12 0 1024 -7 .1 512 .2 512 .1
f 13 0 1024 -7 1 1024 1
f 14 0 1024 -7 0 1024 0

f 20 0 1024 -7 .015 512 .05 512 .023
f 21 0 1024 -7 .01 512 .1 512 .01
f 22 0 1024 -7 .005 1024 .005
f 23 0 1024 -7 .001 1024 .001
f 24 0 1024 -7 .05 1024 .05
f 25 0 1024 -7 .5 1024 .5
f 26 0 1024 -7 .001 1024 .001

;   Sta Dur Amp  Pitch Arnd  PRnd Dense Fn RampIn RampOut GrainDur
i 1 0   1   .488 8.00  .000  13   10    1  .1     .1      20
i 1 +   1   .488 8.00  .000  13   20    1  .1     .1      22
i 1 .   1   .488 8.00  .000  13   80    1  .1     .1      23
i 1 .   1   .488 8.00  .0001 10   10    3  .1     .1      20
s

;   Sta Dur Amp   Pitch Arnd  PRnd Dense Fn RampIn RampOut GrainDur
i 1 0   15  .0488 8.00  .0001 10   400   3  .6     .3      20
i 1 12  16  .061  8.07  .0001 11   500   4  .3     .4      21
i 1 20  8   .061  9.00  .0001 10   300   5  .3     .5      20
i 1 26  3   .0427 10.00 .0001 11   350   3  .2     .3      20
i 1 28  4   .0488 10.03 .0001 12   400   4  .2     .5      21
i 1 30  6   .0427 10.05 .0001 11   450   3  .2     .5      21
i 1 28  10  .0488 7.00  .0001 10   500   4  .3     .4      20
i 1 36  2   .058  8.05  .0001 11   200   5  .3     .4      20
s

;    Sta  Dur  Amp    Pitch  Arnd   PRnd  Dense  Fn  RampIn  RampOut GrainDur
</CsScore>
</CsoundSynthesizer>
