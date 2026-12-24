<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mdm-flare.csd: Flare
; Unknown author. From The Csound Catalog: Dr.B's Models: MIDI. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

; Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·Ã·

          instr     1

knote     =         cpsmidinn(p4)
iveloc    =         1*p5/127
kgate     linenr    iveloc, 0, .5, .01

k1        expseg    .0116*.001, 5*.05, .0116, 5*.7, .0116, 5*.2, .0116*.05 ; AMPSEG
; p9=SCALING OF CRESC
k2        expseg    .5, 5*.1, 20, 5*.9, 20                      ; INDX SEG
k3        expseg    100*1.03, 5*.05, 100, 5*.95, 100            ; CARRIER SEG
k4        expseg    200*1.02, 5*.05, 200, 5*.95, 200            ; MOD SEG
k5        expseg    200*1.05, 5*.05, 200*.95, 5*.85, 200, 5*.1, 200*5
k6        linseg    500, 5, 500*.1                              ; p9=KCF
k7        linseg    1000*.5, 5, 1000*2                          ; p10=KBW
a1        foscili   k1, 1, knote, 200, k2, 1, 0
a2        reson     a1, k6, k7, 0, 0
          outs      (a2*kgate)*.2, (a2*kgate)*.2
          endin
</CsInstruments>
<CsScore>
f 1 0 512 9 1 1 0  ; GEN9
f 2 0 512 7 0 256 1 256 0  ; GEN7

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
