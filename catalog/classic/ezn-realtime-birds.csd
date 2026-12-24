<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-realtime-birds.csd: Birds on the Keyboard
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Real Time Midi Controlled Csound
; by Hans Mikelson  February 2000
; Tested with Maldonado's Csound on a 300 MHz Pentium
; I use the following one line batch file csm.bat:
; csound -+K2 -+q -b128 -+p4 -+O %1.orc %1.sco
; Called as follows for rtbirds.orc & rtbirds.sco:
; csm rtbirds

; Birdsong instrument
          instr     1

ivel      =         p5                          ; Velocity
iamp      tablei    ivel, 3                     ; Convert to amplitude
ifqc1     =         cpsmidinn(p4)               ; Get the note in cps
ifqc      =         ifqc1*4

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05         ; Declick envelope

imstrt    midictrl  50, 0, 50                   ; Mod start
imend     midictrl  56, 0, 50                   ; Mod end
imdur     midictrl  52, 0, 2                    ; Mod duration
ipan      =         rnd(1)                      ; Random panning
kmdpth    midictrl  21, 0, 1                    ; Mod depth

; Ramp from the start rate to the end rate
kmrate    linseg    imstrt, imdur, imend, imdur, imend

kamod     oscil     kmdpth, kmrate, 1           ; Amplitude modulation oscillator
kfmod     oscil     kmdpth, kmrate, 1           ; Frequency modulation oscillator

aout      oscil     1-kamod, (1+kfmod)*ifqc, 1  ; Birdcall sound

          outs      (aout*kamp*sqrt(ipan))/32768, (aout*kamp*sqrt(1-ipan))/32768 ; Output

          endin
</CsInstruments>
<CsScore>
; Real Time Midi Controlled Csound
; Tested with Maldonado's Csound

f 1 0 65536 10 1  ; Sine
f 2 0 128 -5 100 128 5000  ; Fco
f 3 0 128 -7 2000 128 10000  ; Amp
f 19 0 1024 19 .5 .5 270 .5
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
e
</CsScore>
</CsoundSynthesizer>
