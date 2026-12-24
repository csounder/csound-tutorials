<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-switch-four.csd: Four Instruments in One
; Gabriel Maldonado. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         10
nchnls    =         2
0dbfs     =         1

; Gabriel Maldonado
; "FOUR IN ONE" EXAMPLE OF USING MIDIC7 AS A SWITCH FOR SEVERAL INSTRUMENTS
; Controller 7 - switch timbres
; Controller 72 - scale parameter1
; Controller 73 - scale parameter2
          instr     1
icps      =         cpsmidinn(p4)
iamp      =         .4*p5/127

; /////////////////////////////////////////////////////////////////////
ijump     =         2                      ; controller 21, 0 to 4
; 1=instr1
; 2=instr2
; 3=instr3
; 4=instr4
; //////////////////////////////////////////////////////////////////////
kctr1     init      0.5                    ; controller 22, 0 to 1
kctr2     init      0.5                    ; controller 23, 0 to 1
; //////////////////////////////////////////////////////////////////////
          if ijump > 1 goto two            ; IMIDIC7 DEPENDENT JUMP
; instrument 1 (simple oscillator plus amp envelope)
kmp       linenr    iamp, .01, 1, .03      ; AMPENV
a1        oscili    kmp, icps, 2           ; AUDIO OSCILLATOR
          goto out
two:
          if ijump > 2 goto three
; iNSTRUMENT 2 (FM SYNTHESIS)
kctr1     init      32
kctr2     init      32
kmp       linenr    iamp, .04, .2, .03     ; AMPENV
kndx      oscil1i   0, 30, .6, 10          ; MOD INDEX CONTROL
a1        foscili   kmp, icps, 1, kctr1*8, kndx*kctr2, 1
          goto out
three:
          if ijump > 3 goto four
; iNSTRUMENT 3 (RING MODULATION )
kmp       linenr    iamp, .04, .2, .03     ; AMPENV
kctr1     init      32
kctr2     init      32
am1       oscili    kmp, icps, 1           ; CARRIER
am2       oscili    icps, icps*kctr2*2, 1  ; MODULATOR
a1        =         am1*4+(kctr1*am1*am2*.5) ; RING MODULATION
a1        clip      a1, 2, iamp            ; CLIP MODULATION
          goto out
four:
; INSTRUMENT 4 (KARPLUS-STRONG SYNTHESIS)
kmp       linenr    iamp, 0, .2, .03       ; ampenv
a1        pluck     kmp, icps, 10000, 5, 1
out:
          outall    a1*.8
          endin
</CsInstruments>
<CsScore>
; Use of imidic7 for switching several instruments

f 1 0 2048 10 1  ; SINE TABLE
f 2 0 2048 10 1 .5 .4 .2 0 0 1  ; INSTR1 WAVEFORM
f 5 0 2048 21 1  ; RAND TABLE
f 10 0 2049 5 .001 2 1 126 .2  ; FM MOD ENVELOPE
f 11 0 2049 7 .05 20 1 108 .05  ; AM CLIP ENVELOPE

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
