<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-dem-swarm.csd: Swelling Swarm with Reverb
; Paris Smaragdis. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1  ; CELESTA (ADD)
kfreq     =         cpsmidinn(p4)
iveloc    =         p5
kgate     linenr    iveloc/(128*3), 0, 1, .1

k1        line      32000, 2, 0
k2        oscil     1000, 3, 1
k1        =         k1 + k2
a1        oscil     k1, kfreq + k2*.005, 1
a2        oscil     k1, 4.1*kfreq + k2*.005, 1
; out      (a1 + a2/2) * kgate
ga1       =         (a1 + a2/2) * kgate
          endin

          instr     2
ikfreq    =         cpsmidinn(p4)
kfreq     =         cpsmidinn(p4)
iveloc    =         p5
kgate     linenr    iveloc/128, 0, .1, .1

a1        pluck     35000, kfreq/2, ikfreq/2, 0, 1
a1        butterlp  a1, 100
; out      a1 * kgate * 7
ga1       =         ga1 + a1 * kgate * 7
          endin

          instr     3  ; SLOW STRINGS (SUB)
kfreq     =         cpsmidinn(p4)
iveloc    =         p5
kgate     linenr    iveloc/128, 0, .5, .1

k1        linseg    0, .5, 32000, .5, 25000
k2        oscil     kfreq*.005, 3, 1
a1        oscil     k1, kfreq + k2, 2
a2        oscil     k1, kfreq + k2 + 1, 2
a3        oscil     k1, 2*(kfreq + k2), 2
a1        butterlp  a1 + a2 + a3, 1200
; out      a1/4 * kgate
ga1       =         ga1 + a1/4 * kgate
          endin

          instr     129
ga1       butterhp  ga1, 20
ab        =         ga1
a1        reverb2   ga1, 1.7, .5
          outall    ((ab + a1/10))/46152
; out      ga1
ga1       =         0
          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1
f 2 0 1024 7 -1 24 1 1000 -1

i 129 0 30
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
</CsScore>
</CsoundSynthesizer>
