<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ezn-realtime-fof.csd: Choir for a Keyboard
; Hans Mikelson. From The Csound Catalog: The Csound Ezine. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Real Time Midi Controlled Csound
; by Hans Mikelson  July 1999
; Tested with Maldonado's Csound on a 300 MHz Pentium
; I use the following one line batch file csm.bat:
; csound -+K -+q -b128 -+p4 -+O %1.orc %1.sco
; Called as follows for fofrt.orc & fofrt.sco:
; csm anmod
gifqc     init      440
gasigl    init      0
gasigr    init      0

; Simple fof sound
          instr     1

ivel      =         p5                                      ; Velocity
iamp      tablei    ivel, 3                                 ; Convert to amplitude
ifqc      =         cpsmidinn(p4)                           ; Get the note in cps

; Amp   Rise, Dec, AtDec
kamp      linenr    iamp, .05, .05, .05                     ; Declick envelope
kven      linseg    0, .2, 0, .1, .02, .1, .02              ; Vibrato ramp
kvbr      oscil     kven, 6, 1                              ; Vibrato LFO

kfqcl     =         (kvbr+1)*ifqc                           ; Calculate vibrato

; Generate three different formants
; Amp  Fund   Form  Oct Band Rise  Dur1  Dec   OvrLps  FnA FnB Dur2
a1l       fof       .16, kfqcl, 564, 0, 200, .003, .017, .005, 40, 1, 19, 2, 0, 1
a2l       fof       .08, kfqcl, 1156, 0, 200, .003, .017, .005, 40, 1, 19, 2, 0, 1
a3l       fof       .06, kfqcl, 2552, 0, 200, .003, .017, .005, 40, 1, 19, 2, 0, 1

aoutl     butterlp  a1l+a2l+a3l, 5000                       ; Lowpass filter

          outs      (aoutl*kamp)/32768, (aoutl*kamp)/32768  ; Output

          endin
</CsInstruments>
<CsScore>
; Real Time Midi Controlled Csound
; Tested with Maldonado's Csound

f 1 0 65536 10 1  ; Sine
f 3 0 128 -7 10000 128 30000  ; Amp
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
