<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg56.csd: Page 56: Vibrato
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     2

iamp      =         p4
ipch      =         int( cpspch( p5 ) )
ivar      =         p6  ; Variation of frequency in Hz
ivib      =         p7  ; Vibrato speed in Hz

a2        oscil     iamp, 1 / p3, 1
a3        oscil     ivar, ivib, 3
a3        =         ipch + a3
a2        oscil     a2, a3, 2
          outall    a2 * 8

          endin
</CsInstruments>
<CsScore>
f 1 0 512 -7 0 20 .99 471 .99 20 0  ; GEN7
f 2 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7
f 3 0 512 10 1  ; GEN10

i 2 0 2 .107 8.00 2.627 8.023
i 2 2 1 .107 8.04 3.287 8.023
s
f 0 1
s
f 3 0 512 -7 0 512 .999
i 2 0 2 .107 8.00 178.082 .5
i 2 2 1 .107 8.09 0       1
</CsScore>
</CsoundSynthesizer>
