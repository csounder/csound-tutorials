<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; ct3-trumpet-vibrato.csd: A Tone with Vibrato
; Skupinsk. From The Csound Catalog: Catalog 3.0: MIDI, Opcode Tricks and Collections. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1
i1        =         cpspch(p4)
k2        expseg    .01, p3*.25, 2000, p3*.65, 1500, p3*.1, .01
k1        oscil     i1*.02, 7, 2
a1        oscili    k2, i1+k1, 3
          outall    a1/2341
          endin
</CsInstruments>
<CsScore>
f 1 0 512 10 .8 1 .6 .4
f 2 0 512 10 1
f 3 0 512 10 .5 .7 .3 .9

i 1 1 5 8.09
i 1 8 2 8.04
</CsScore>
</CsoundSynthesizer>
