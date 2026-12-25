<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; drv-police-siren.csd: Police Siren
; Rory Walsh. From The Csound Catalog: The External Drive: One Last Pass. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

; Initialize the global variables.

; Rory Walsh, 2016

          instr     SIREN
kSpeed    line      .2, p3, .4
k1        oscil     800, kSpeed, 1
a1        vco2      .5*1, 300+k1
a1        clip      a1, 1, 1
          outs      ((a1)*0.5)*2.1, ((a1)*0.5)*2.1

          endin

; this instrument is used to display graph in Cabbage..
</CsInstruments>
<CsScore>
f 1 0 4096 16 0 2048 -6 1 2048 -3 0
i "SIREN" 0 15
e
</CsScore>
</CsoundSynthesizer>
