<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-detuned-arp.csd: Three LFOs Play an Arpeggio
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; 23arpeggiator.csd

          instr     1                                         ; Arpeggiator

inum      =         p4
icps      =         cpsmidinn(p4)
ivol      =         .107                                      ; controller 70, 500 to 10000
iamp      =         ivol*p5/127

iatk      init      rnd(.02)+.003
idetune   =         25                                        ; controller 73, 0 to 50
kmp       linsegr   0, iatk, iamp, 1, iamp, 2, iamp*.2, 1, 0  ; **use relase < 7 secs
amp       interp    kmp

kosc1     oscil     2, 4, 2
kosc2     oscil     2, .5, 2
kosc3     oscil     2, 2, 2
kosc4     oscil     2, 1, 2
kosc5     oscil     2, .25, 2

k1        =         kosc1 + kosc2 + kosc3 + kosc4

a1        oscili    amp, icps * k1, 1
a2        oscili    amp, icps * .994 * k1, 1
a3        oscili    amp, icps * .006 * k1, 1
a4        oscili    amp, icps * .501 * k1, 1
a5        =         a1 + a2 + a3 + a4
          outall    a5

          endin
</CsInstruments>
<CsScore>
f 1 0 1024 10 1 .5 .333 .25 .125  ; GEN10
f 2 0 2 7 1 1 1 0 0 1 0  ; GEN7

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
