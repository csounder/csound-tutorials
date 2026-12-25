<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-algo-melody-and-chords.csd: Algo
; Tommy Hass. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; kr     =   4410
; "Algo" Created by Tommy Hass 2011

garvb     init      0

          instr     1000                                        ; This instrument is based on Dr. B's instrument from toot12
iseed     =         p7
iamp      =         ampdbfs(p4)
idirect   =         p5
ilforate  =         p6                                          ; rate for lfo and random index
itab      =         p8
itsize    =         p9

; Vibrato LFO
klfoamp   linseg    0, p3, 2
klfo      oscil     klfoamp, 8, 1

; Pick a random value from f 20 (note values)
krhythmindex randh     int(6), ilforate, iseed
knotedur  table     abs(krhythmindex), 20

; Pick random notes from specified table

; Melody                  ; Rests are randomly inserted into the melody.
kindex    randh     int(itsize), knotedur, iseed
kpitch    table     abs(kindex), itab
kamp      linseg    0, p3 * .01, iamp, p3 * .94, iamp, p3 * .01, 0 ; amp envelope
amelody   foscil    kamp, cpspch(kpitch)+klfo, 1, 2, 1.5, 1     ; audio oscillator

; Chord tones
kindex2   randh     int(itsize), knotedur, iseed
kpitch2   table     abs(kindex2), itab
kamp2     linseg    0, p3 * .01, iamp, p3 * .94, iamp, p3 * .01, 0
achordtone1 foscil    kamp2, cpspch(kpitch2), 1, 2, 1.5, 1

kindex3   randh     int(itsize-2), 0, iseed
kpitch3   table     abs(kindex3), itab
kamp3     linseg    0, p3 * .01, iamp, p3 * .94, iamp, p3 * .01, 0
achordtone2 foscil    kamp3, cpspch(kpitch3-1.00), 1, 2, 1.5, 1

; Bass part
kindex4   randh     int(itsize-2), 0, iseed
kpitch4   table     abs(kindex4), itab
kamp4     linseg    0, p3 * .01, iamp, p3 * .94, iamp, p3 * .01, 0
abass     foscil    kamp4, cpspch(kpitch4-2.00), 1, 2, 3, 1
ax        =         ( (amelody) + (achordtone1 + achordtone2 *.4) + (abass * .65) )*.2
          vincr     garvb, ax
          outs      ax, ax
          endin

          instr     99
          denorm    garvb
aL, aR    reverbsc  garvb * 0.17, garvb * 0.17, 0.92, 10000
          clear     garvb
          outs      aL, aR
          endin
</CsInstruments>
<CsScore>
f 20 0 8 -2 1.0 2.0 3.0 4.0 6.0 8.0

; Sine wave
f 1 0 8192 10 1

; C Minor scale
f 2 0 8 -2 8.00 8.02 8.03 8.05 8.07 8.08 8.10 9.00 9.02

; C Major scale
f 3 0 8 -2 8.00 8.02 8.04 8.05 8.07 8.09 8.11 9.00 9.02

; C Major
f 4 0 8 -2 8.00 8.04 8.07 9.00 0.00 0.00

; D Minor
f 5 0 8 -2 8.02 8.05 8.09 9.02 0.00 0.00

; E Minor
f 6 0 8 -2 7.11 8.04 8.07 8.11 0.00 0.00

; F Major
f 7 0 8 -2 7.09 8.00 8.05 8.09 0.00 0.00

; G Major
f 8 0 8 -2 7.07 7.11 8.02 8.07 8.11 0.00 0.00

; A Minor
f 9 0 8 -2 7.09 8.00 8.04 8.09 0.00 0.00

; B Diminished
f 10 0 8 -2 7.11 8.02 8.05 8.11 0.00 0.00

; C Major7
f 11 0 8 -2 8.00 8.04 8.07 8.11 9.00 0.00 0.00

; D Minor7
f 12 0 8 -2 8.02 8.05 8.09 9.00 9.02 0.00 0.00

; E Minor7
f 13 0 8 -2 7.11 8.02 8.04 8.07 8.11 9.02 0.00 0.00

; F Major7
f 14 0 8 -2 7.09 8.00 8.04 8.05 8.09 0.00 0.00

; G7
f 15 0 8 -2 7.07 7.11 8.02 8.05 8.07 8.11 0.00 0.00

; A Minor
f 16 0 8 -2 7.09 8.00 8.04 8.07 8.09 0.00 0.00

; B Diminished
f 17 0 8 -2 7.11 8.02 8.05 8.09 8.11 0.00 0.00

; F Minor
f 18 0 8 -2 7.09 8.00 8.05 8.08 0.00 0.00

; G Minor
f 19 0 8 -2 7.07 7.10 8.02 8.07 8.10 0.00 0.00

;       p3     p4    p5        p6        p7       p8     p9

; DIATONIC TRIADS

; DIATONIC SEVENTH CHORDS

; MODAL INTERCHANGE CHORDS

i 99 0 -1

; Create a random melody based on a chord tones
; CHORD(duration)

i 1000 0 4 -4 0 4 2 4 6.

b 4
i 1000 0 4 -4 0 4 2 12 7.

b 8
i 1000 0 4 -4 0 4 2 16 7.

b12
i 1000 0 4 -4 0 4 2 15 8.

b 16
i 1000 0 4 -4 0 4 1.5 11 7.

b20
i 1000 0 2 -4 0 4 2 7 6.

b 22
i 1000 0 2 -4 0 4 2 18 6.

b 24
i 1000 0 4 -4 0 4 2 4 6.

e 50
</CsScore>
</CsoundSynthesizer>
