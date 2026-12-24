<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-realtime-analog.csd: Analog Synth from 1999
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Real Time Midi Controlled Csound
; by Hans Mikelson  March 1999
; Tested with Maldonado's Csound on a 300 MHz Pentium
; I use the following one line batch file csm.bat:
; csound -+K -+q -b128 -+p4 -+O %1.orc %1.sco
; Called as follows for anmod.orc & anmod.sco:
; csm anmod
gifqc     init      440

; Simple analog saw
          instr     1

ivel      =         p5                             ; Velocity
iamp      tablei    ivel, 3                        ; Convert to amplitude
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05            ; Declick envelope

; Low pass filter frequency
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfco      tablei    kfce*kfcs, 2                   ; Change scaling form 0-127 to 20-20000

; Low pass filter resonance
krzs      midictrl  56, 20                         ; Q controller
krez      =         krzs*.01                       ; Adjust 0-127 to 0-1.27

; Amp Fqc   Wave PW   Sine Delay
asig      vco       1, ifqc, 1, 1, 1, .1           ; Oscillator 1
aout      moogvcf   asig, kfco, krez               ; Filter 1

          outs      (aout*kamp)/91022, (aout*kamp)/91022 ; Output

          endin

; Chorus sweep saw pad
          instr     2

iwave     =         1                              ; Sine
ivel      =         p5                             ; Velocity
iamp      tablei    ivel, 3                        ; Convert to Amp
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps
irtfq     =         sqrt(ifqc)                     ; sqrt(frequency)
iofqc     =         1/ifqc                         ; 1/frequency
ifqcl     =         ifqc*.998                      ; Stereo detuning for left oscillator
ifqcr     =         ifqc*1.002                     ; Stereo detuning for right oscillator

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .2, .2, .2               ; Declick envelope

klfo2     oscil     .2, .5, 1                      ; Low frequency sweep
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfc2      tablei    kfce*kfcs*(1+klfo2), 2         ; Change scaling form 0-127 to 20-20000
kfc3      =         kfce*kfc2*irtfq                ; Sweep frequency and avoid stepping
kfc4      =         (kfc3 <= 10000) ? kfc3 : 10000
kfco      port      kfc4, .01

krzs      midictrl  56                             ; Q controller
krezm     =         krzs*.01                       ; Adjust 0-127 to 0-1.27

kmw       midictrl  1                              ; Modwheel
klfo1     oscil     kmw*.0001, 6, 1
kvbr      =         1+klfo1

asig2     vco       1, ifqcl*kvbr*1.01, 1, 1, 1, iofqc ; Oscillator 1

; Amp Fqc              Wave  PW   Sine Delay
asigl     vco       1, ifqcl*kvbr, 1, 1, 1, iofqc  ; Oscillator 1
aoutl     moogvcf   asigl+asig2, kfco, krezm       ; Filter 1

asigr     vco       1, ifqcr*kvbr, 1, 1, 1, iofqc  ; Oscillator 2
aoutr     moogvcf   asigr-asig2, kfco, krezm       ; Filter 2

          outs      (aoutl*kamp)/91022, (aoutr*kamp)/91022 ; Output

          endin

; Pulse width modulation with portamento
          instr     3

iwave     =         1                              ; Sine
iamp      =         p5                             ; Velocity
iamp      =         iamp*200+10000                 ; Convert to Amp
ifqco     init      gifqc
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps
gifqc     =         ifqc
idfqc     =         abs(ifqco-ifqc)
kfqc      linseg    ifqco, .001*idfqc+.01, ifqc, .1, ifqc ; Linear pitch portamento

krtfq     =         sqrt(kfqc)                     ; sqrt(frequency)
kofqc     =         1/kfqc                         ; 1/frequency
kfqcl     =         kfqc*.999                      ; Stereo detuning for left oscillator
kfqcr     =         kfqc*1.001                     ; Stereo detuning for right oscillator

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05            ; Declick envelope
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfc2      =         exp(kfcs*.05)                  ; Exponential controller
krzs      midictrl  56, 20                         ; Q controller
krezm     =         krzs*.01                       ; Adjust 0-127 to 0-1.27

kfco      port      kfce*kfc2*krtfq, .01           ; Sweep frequency and avoid stepping

klfo1     oscil     .4, kfqc*.005, 1
kpw       =         1+klfo1

; Amp Fqc    Wave PW   Sine Delay
asigl     vco       1, kfqcl, 2, kpw, 1, .1        ; Oscillator 1
aoutl     moogvcf   asigl, kfco, krezm             ; Filter 1

asigr     vco       1, kfqcr, 2, kpw, 1, .1        ; Oscillator 2
aoutr     moogvcf   asigr, kfco, krezm             ; Filter 2

          outs      (aoutl*kamp)/91022, (aoutr*kamp)/91022 ; Output

          endin

; Simple analog square with rezzy
          instr     4

ivel      =         p5                             ; Velocity
iamp      tablei    ivel, 3                        ; Convert to amplitude
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05            ; Declick envelope

; Low pass filter frequency
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfco      tablei    kfce*kfcs, 2                   ; Change scaling form 0-127 to 20-20000

; Low pass filter resonance
krez      midictrl  56                             ; Q controller

; Mod wheel vibrato
kmw       midictrl  1                              ; Modwheel
klfo1     oscil     kmw*.0002, 6, 1
kvbr      =         1+klfo1

; Amp   Fqc        Wave PW   Sine Delay
asig      vco       1, ifqc*kvbr, 2, 1, 1, .1      ; Oscillator 1
aout      rezzy     asig, kfco, krez               ; Filter 1

          outs      (aout*kamp)/91022, (aout*kamp)/91022 ; Output

          endin

; Simple analog saw
          instr     5

; Get note velocity and pitch
ivel      =         p5                             ; Velocity
iamp      tablei    ivel, 3                        ; Convert to amplitude
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05            ; Declick envelope

; Low pass filter frequency
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfco      tablei    kfce*kfcs, 2                   ; Change scaling form 0-127 to 20-20000

; Low pass filter resonance
krez      midictrl  56                             ; Q controller

; Mod wheel vibrato
kmw       midictrl  1                              ; Modwheel
klfo1     oscil     kmw*.0002, 6, 1
kvbr      =         1+klfo1

; Amp   Fqc        Wave PW   Sine Delay
asig      vco       1, ifqc*kvbr, 1, 1, 1, .1      ; Oscillator 1
aout      rezzy     asig, kfco, krez, 1            ; Filter 1

          outs      (aout*kamp)/91022, (aout*kamp)/91022 ; Output

          endin

; Simple analog saw with pareq
          instr     6

; Get note velocity and pitch
ivel      =         p5                             ; Velocity
iamp      tablei    ivel, 3                        ; Convert to amplitude
ifqc      =         cpsmidinn(p4)                  ; Get the note in cps

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05            ; Declick envelope

; Low pass filter frequency
kfce      expseg    .2, .1, 1, .2, .8, .1, .8      ; Fco envelope
kfcs      midictrl  50, 10                         ; Fco controller
kfco      tablei    kfce*kfcs, 2                   ; Change scaling form 0-127 to 20-20000

; Low pass filter resonance
krzs      midictrl  56                             ; Q controller
krez      =         krzs*.1

; Mod wheel vibrato
kmw       midictrl  1                              ; Modwheel
klfo1     oscil     kmw*.0002, 6, 1
kvbr      =         1+klfo1

; Amp   Fqc        Wave PW   Sine Delay
asig      vco       1, ifqc*kvbr, 1, 1, 1, .1      ; Oscillator 1
aout      pareq     asig, kfco, .01, krez, 2       ; High shelf

          outs      (aout*kamp*.5)/91022, (aout*kamp*.5)/91022 ; Output

          endin
</CsInstruments>
<CsScore>
; Real Time Midi Controlled Csound
; Tested with Maldonado's Csound

f 1 0 65536 10 1  ; Sine
f 2 0 128 -5 100 128 5000  ; Fco
f 3 0 128 -7 10000 128 30000  ; Amp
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

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 3 17.6 0.66 48 100
i 3 18.2 0.66 55 80
i 3 18.8 0.66 60 90
i 3 19.4 0.66 63 85
i 3 20   0.66 67 95
i 3 20.6 0.66 72 110
i 3 21.2 0.66 70 90
i 3 21.8 1.32 67 80
i 3 23   3    48 85
i 3 23   3    60 85
i 3 23   3    63 85
i 3 23   3    67 85

; a phrase for the keyboard: p4 = MIDI key, p5 = velocity
i 4 26.4 0.66 48 100
i 4 27   0.66 55 80
i 4 27.6 0.66 60 90
i 4 28.2 0.66 63 85
i 4 28.8 0.66 67 95
i 4 29.4 0.66 72 110
i 4 30   0.66 70 90
i 4 30.6 1.32 67 80
i 4 31.8 3    48 85
i 4 31.8 3    60 85
i 4 31.8 3    63 85
i 4 31.8 3    67 85
</CsScore>
</CsoundSynthesizer>
