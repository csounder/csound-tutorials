<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; 2902.csd: Analog Synthesizer with Pulse and Sawtooth Oscillators
; Michael A. Pocino. From The Csound Book, chapter 29. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr    2902     ; ANALOG SYNTH WITH PULSE AND SAWTOOTH OSCILLATORS
ilforate  =        2.3      ; LFO SPEED IN HZ
isawlvl   =        0.5      ; LEVEL OF SAWTOOTH WAVEFORM
ipwmlvl   =        0.5      ; LEVEL OF PULSE WAVEFORM
ipwm      =        0.2      ; DC OFFSET OF PULSE WIDTH
ipwmlfo   =        0.1      ; DEPTH OF PULSE-WIDTH MODULATION
ivcffrq   =        800      ; CUTOFF OF GLOBAL LOWPASS FILTER
ienvflt   =        200      ; MAX CHANGE IN LPF CUTOFF BY ENVELOPE
ikbdflt   =        0.1      ; RELATIVE CHANGE IN LPF CUTOFF TO PITCH
iatt      =        0.2      ; ATTACK LENGTH COMPARED TO NOTE DURATION
idec      =        0.1      ; DECAY LENGTH COMPARED TO NOTE DURATION
isus      =        0.8      ; SUSTAIN LEVEL (1 IS FULL STRENGTH)
irel      =        0.2      ; RELEASE LENGTH COMPARED TO NOTE DURATION
isteady   =        1-(iatt+idec+irel) ; LENGTH OF SUSTAIN LEVEL
; THE OSCILLATORS
klfo      oscil    1, ilforate, 1 ; GENERATE LFO
asaw      oscili   1, p5, 3 ; GENERATE SAWTOOTH
apwm      table    asaw/2+(klfo*ipwmlfo+ipwm), 4, 1, 0.5
awaves    =        isawlvl*asaw+ipwmlvl*apwm ; MIX THE WAVEFORMS
; THE ENVELOPE
kenv      linseg   0, iatt*p3, 1, idec*p3, isus, isteady*p3, isus, irel*p3, 0
; THE FILTER
klpfcut   =        ivcffrq+p5*ikbdflt+ienvflt*kenv
alpf      butterlp awaves, klpfcut
          outall   p4*kenv*alpf
          endin
</CsInstruments>
<CsScore>
f1   0  1024  10 1                  ; sine wave for the LFO
f3   0  1024  7 -1 1024 1           ; sawtooth waveform
f4   0  1024  7 -1 512 -1 0 1 512 1 ; comparator

; ins   strt  dur  amp   freq
i 2902  0     6    0.18  110
i 2902  0     6    0.18  165
i 2902  1     5    0.18  55
i 2902  1     5    0.12  440
i 2902  1     5    0.12  220
i 2902  1     5    0.12  660
i 2902  1     5    0.12  330
i 2902  6     6    0.18  87
i 2902  6     6    0.18  131
i 2902  6     6    0.18  44
i 2902  6     6    0.12  349
i 2902  6     6    0.12  523
i 2902  6     3    0.12  262
i 2902  9     3    0.12  294
i 2902  12    3    0.12  330
i 2902  12    6    0.18  110
i 2902  12    6    0.18  165
i 2902  12    6    0.18  55
i 2902  12    6    0.12  440
i 2902  12    6    0.12  220
i 2902  12    6    0.12  660
</CsScore>
</CsoundSynthesizer>
