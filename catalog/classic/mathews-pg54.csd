<CsoundSynthesizer>
<CsOptions>
-odac
</CsOptions>
<CsInstruments>
; mathews-pg54.csd: Page 54: An Envelope and a Wave
; Max Mathews, in Csound by Jacob Joaquin. From The Csound Catalog: Mathews: The Technology of Computer Music. Classic style.

sr        =         44100
ksmps     =         32
nchnls    =         2
0dbfs     =         1

          instr     1

iamp      =         p4
ipch      =         int( cpspch( p5 ) )

a2        oscil     iamp, 1 / p3, 1
a2        oscil     a2, ipch, 2
          outall    a2 * 8

          endin
</CsInstruments>
<CsScore>
f 1 0 512 -7 0 20 .99 471 .99 20 0  ; GEN7
f 2 0 512 -7 0 50 .999 155 .999 101 -.999 155 -.999 50 0  ; GEN7

i 1 0 2 .107 8.00
i 1 2 1 .107 8.04
e 3
</CsScore>
</CsoundSynthesizer>
