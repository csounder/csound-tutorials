<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-rippin-bell.csd: Risset Bell for the Keyboard
; Greg Rippin. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Greg Rippin
; NYU
; 3/24/01

          instr     1                                           ; based on Risset bell instrument
idur      =         3
iamp      =         20000*p5/127
ifrq      =         cpsmidinn(p4)
kpan      init      0.496063                                    ; controller 16, 0 to 1
klfoc     linseg    0, idur*.25, 0, idur*.25, iamp*.002, idur*.5, iamp*.001 ; lfo delay control
klfot     oscil     klfoc, 6, 3                                 ; tremelo lfo
klfov     oscil     klfoc*.1, ifrq*.01, 3                       ; vibrato lfo
kenv      oscil     iamp, 1/idur, 8
kmidenv   linenr    1, .01, 3, 1
asig      oscil     (kenv*kmidenv)+klfot, ifrq+klfov, 3
aoutl     =         asig*kpan
aoutr     =         asig*(1-kpan)
          outs      aoutl/32768, aoutr/32768
          endin
</CsInstruments>
<CsScore>
; Greg Rippin
; NYU
; 3/20/01

f 3 0 4096 10 1  ; sinewave
f 8 0 512 5 1 512 .00097  ; envelope from Risset's bell instrument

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
