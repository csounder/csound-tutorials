<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-risset-arp-keys.csd: Risset's Arpeggio on the Keys
; Jean-Claude Risset. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1                          ; Risset Arpeggio

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127

; p4   =   FREQ OF FUNDAMENTAL (HZ)
; p5   =   AMP
; p6   =   INITIAL OFFSET OF FREQ - .03 HZ
; INIT VALUES CORRESPOND TO FREQ. OFFSETS FOR OSCILLATORS BASED ON ORIGINAL P6

i1        =         1*.03
i2        =         2*.03
i3        =         3*.03
i4        =         4*.03

ampenv    linenr    iveloc*.0473, .01, 1, .01  ; A SIMPLE ENVELOPE TO PREVENT CLICKING.
a1        oscili    ampenv, knote, 1           ; NINE OSCILLATORS WITH THE SAME AMPLITUDE ENV
a2        oscili    ampenv, knote+i1, 1        ; AND WAVEFORM, BUT SLIGHTLY DIFFERENT
a3        oscili    ampenv, knote+i2, 1        ; FREQUENCIES TO CREATE THE BEATING EFFECT
a4        oscili    ampenv, knote+i3, 1
a5        oscili    ampenv, knote+i4, 1
a6        oscili    ampenv, knote-i1, 1
a7        oscili    ampenv, knote-i2, 1
a8        oscili    ampenv, knote-i3, 1
a9        oscili    ampenv, knote-i4, 1
          outall    (a1+a2+a3+a4+a5+a6+a7+a8+a9)

          endin
</CsInstruments>
<CsScore>
; RISSET'S ARPEGGIO SCORE
f 1 0 1024 10 1 0 0 0 .7 .7 .7 .7 .7 .7  ; GEN10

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
