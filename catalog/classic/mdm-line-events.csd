<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-line-events.csd: Play from the Command Line
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; NOTES:
; 1 - from the terminal you can play from a MIDI keyboard (set your -M device correctly first!)
; commandline:  > csound midiLineEvent.csd
; 2 - from the terminal you can type on line events and hit return
; commandline1: >  csound midiLineEvent.csd
; commandline2: >  i1 0 4 60 1000
; commandline3: >  i1 0 5 69 810
; commandline4: >  i1 0 7 71 690
; 3 - from the terminal you can feed the waiting .csd a text file containing the score
; commandline1: >  csound midiLineEvent.csd < midiLineEvent.sco
; remember - you can play from the MIDI keyboard at the same time as you type in text from the ascii keyboard

; global vars for reverb channels
gaREVERBl init      0
gaREVERBr init      0

          instr     1

itable    =         1
kcps      =         cpsmidinn(p4)      ; p4 should be a midi note number 1..128
kamp      =         .131               ; amplitude - use a value < 10000 to avoid distortion
kenv      madsr     .005, .05, .7, .5  ; envelope
klfo      lfo       .1, 5              ; tremolo - amplitude 10%, period 1/5 sec

; fm oscillator - uses table defined in f 1 too
kcarrier  =         2
kmodulation =         4
kindex    =         kenv
aout      foscil    kenv*(1+klfo), kcps, kcarrier, kmodulation, kindex, itable

; basic oscillator - use the sine sum table defined in f 1, an octave lower
aout2     oscil     kenv*(1+klfo), kcps*.5, itable

aout      =         (aout+aout2)*kamp  ; sum the audio from the two oscillators and multiply it by amplitude

          outs      aout, aout         ; dry output

ireverbamount =         .35            ; sends the 15% of the audio to the reverb channel

gaREVERBl =         gaREVERBl+aout*ireverbamount
gaREVERBr =         gaREVERBr+aout*ireverbamount
          endin

          instr     100                ; reverb
          denorm    gaREVERBl
          denorm    gaREVERBr
aoutl, aoutr reverbsc  gaREVERBl, gaREVERBr, .86, 4000
          outs      aoutl, aoutr
gaREVERBl =         0
gaREVERBr =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 65536 10 1 .5 .25 .125  ; weighted sum of sinusoids - harmonic partials here are 1st=1, 2nd=.5 and so on
i 100 0 14  ; keep the reverb instrument playing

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
</CsScore>
</CsoundSynthesizer>
