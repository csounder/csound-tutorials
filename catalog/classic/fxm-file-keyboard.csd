<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; fxm-file-keyboard.csd: Every Key Plays the Loop
; Unknown author. From The Csound Catalog: Dr.B's Models: Effects and Space. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
inote     =         p4
icps      =         cpsmidinn(p4)
iamp      =         0dbfs*p5/127
kcut      init      5076.38  ; controller 73, 100 to 8000
kvib      init      0        ; controller 72, 0 to 12
kdepth    init      0        ; controller 74, 0 to 2
klfo      lfo       kdepth, kvib
a1        diskin2   "sa_Flavio_Arpeggio03.wav", rnd(1)+1+klfo
a1        butterlp  a1, 100+kcut
          outs      a1*.54, a1*.54

          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 1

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
