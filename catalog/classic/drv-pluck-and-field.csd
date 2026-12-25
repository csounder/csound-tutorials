<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-pluck-and-field.csd: Raspberry Pi: Pluck and Field
; Montez Hardy. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

kcps      =         220
icps      =         220
ifn       =         0
imeth     =         1
imid      =         cpsmidinn(p4)
ivol      =         0.8              ; controller 7, 0 to 1
asig      pluck     1 * ivol, 1 * imid, 1 * icps, ifn, imeth, .1, 10
          outs      asig*.42, asig*.42

          endin

          instr     2

ares      adsr      0.90, .79, .75, .2

ims       =         50
a2        poscil3   ims/10, 1/p3, 2  ; make an LFO
a2        =         a2 + ims/2

icps      =         cpsmidinn(p4)
iwavepck  =         3                ; controller 10, 1 to 5
aout      oscil     0.15, icps, 1
aout2     oscil     0.15, icps, 1 * iwavepck
aouts     =         aout * aout2

ips       =         13.6             ; controller 7, 0 to 17
asig      vdelay    (aouts * ips) * ares, a2, ims

          outs      asig*.42, asig*.42

          endin
</CsInstruments>
<CsScore>
; i 1 5  5 4 ;needs 2 extra parameters (iparm1, iparm2)
; i 1 10 5 6
f 1 0 16384 10 1
f 2 0 16 7 1 8 0 8  ; square
f 3 0 16384 10 1 0.5 0.3 0.25 0.2 0.167 0.14 0.125 .111  ; Sawtooth
f 4 0 16384 10 1 0 0.3 0 0.2 0 0.14 0 .111  ; Square
f 5 0 16384 10 1 1 1 1 0.7 0.5 0.3 0.1  ; Pulse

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
</CsScore>
</CsoundSynthesizer>
